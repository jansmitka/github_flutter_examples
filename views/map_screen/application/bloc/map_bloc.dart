import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:fantarise/src/domain/models/fa_map_graph.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_item.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/items_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/domain/repositories/user_reporitory.dart';
import 'package:fantarise/src/services/enums/item_enums.dart';
import 'package:fantarise/src/settings/constants/jsons.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

part 'map_event.dart';
part 'map_state.dart';
part 'map_bloc.freezed.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final _configRepo = getIt<GameConfigRepository>();
  final _userRepository = getIt<UserRepository>();
  final _loadoutRepository = getIt<LoadoutRepository>();
  final _itemsRepository = getIt<ItemsRepository>();

  StreamSubscription<FAUser>? _userSub;
  StreamSubscription<FaLoadout>? _loadoutSub;
  StreamSubscription<List<FaItem>>? _inventorySub;
  StreamSubscription<FileSystemEvent>? _mapFileSub;

  MapBloc() : super(const MapState()) {
    on<_Init>(_onInit);
    on<_UserChanged>(_onUserChanged);
    on<_LoadoutChanged>(_onLoadoutChanged);
    on<_InventoryChanged>(_onInventoryChanged);
    on<_SetSelectedNode>(_onSetSelectedNode);
    on<_SetSelectedEdge>(_onSetSelectedEdge);
    on<_Unselect>(_onUnselect);
    on<_TravelToNode>(_onTravelToNode);
    on<_TeleportToNode>(_onTeleportToNode);
    on<_FinishTravel>(_onFinishTravel);
  }

  Future<void> _onInit(_Init event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      gameConfig: _configRepo.getConfig(),
      user: event.user,
      loadout: event.loadout,
      inventory: event.inventory,
      selectedNode: null,
      totalTimeToTravelInSeconds: null,
      edgesToTravel: [],
      isTraveling: event.user.travelsToNodeId != null,
      travelsToNode: event.user.travelsToNodeId != null
          ? state.mapGraph?.nodeById[event.user.travelsToNodeId]
          : null,
    ));

    final teleports = <FaItem>[];
    for (final item in event.inventory) {
      if (item.type == ItemType.teleport) {
        teleports.add(item);
      }
    }

    final rawMap = await rootBundle.loadString(
      FAJsons.mainMap,
    );
    final mapGraph = FaMapGraph.fromJson(
      jsonDecode(rawMap) as Map<String, dynamic>,
    );
    emit(state.copyWith(
      mapGraph: mapGraph,
      teleports: teleports,
    ));

    await _userSub?.cancel();
    await _loadoutSub?.cancel();
    await _inventorySub?.cancel();

    _userSub = _userRepository
        .getUserStream(event.user.userId!)
        .listen((user) => add(MapEvent.userChanged(user)));

    _loadoutSub = _loadoutRepository
        .getLoadoutStream(event.user.userId!, event.user.activeLoadoutId)
        .listen((loadout) => add(MapEvent.loadoutChanged(loadout)));

    _inventorySub = _itemsRepository
        .getUserItemsStream(event.user.userId!)
        .listen((inventory) => add(MapEvent.inventoryChanged(inventory)));

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  Future<void> _onUserChanged(
      _UserChanged event, Emitter<MapState> emit) async {
    await _userRepository.cleanupArrivedTravelNodes(
      event.user.userId!,
      event.user.travel,
    );

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      user: event.user,
      isTraveling: event.user.travelsToNodeId != null,
      travelsToNode: event.user.travelsToNodeId != null
          ? state.mapGraph?.nodeById[event.user.travelsToNodeId]
          : null,
    ));

    // Handle loadout stream wiring
    final newLoadoutId = event.user.activeLoadoutId;
    final currentActiveId = state.loadout?.id ?? '';

    if (newLoadoutId != currentActiveId && event.user.userId != null) {
      await _loadoutSub?.cancel();

      _loadoutSub = _loadoutRepository
          .getLoadoutStream(event.user.userId!, newLoadoutId)
          .listen((loadout) => add(MapEvent.loadoutChanged(loadout)));
    }
  }

  Future<void> _onLoadoutChanged(
      _LoadoutChanged event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      loadout: event.loadout,
    ));
  }

  Future<void> _onInventoryChanged(
      _InventoryChanged event, Emitter<MapState> emit) async {
    final teleports = <FaItem>[];
    for (final item in event.inventory) {
      if (item.type == ItemType.teleport) {
        teleports.add(item);
      }
    }

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      inventory: event.inventory,
      teleports: teleports,
    ));
  }

  Future<void> _onFinishTravel(
      _FinishTravel event, Emitter<MapState> emit) async {
    await _userRepository.cleanupArrivedTravelNodes(
      state.user!.userId!,
      state.user!.travel,
    );
  }

  Future<void> _onSetSelectedNode(
      _SetSelectedNode event, Emitter<MapState> emit) async {
    final edgesToTravel = _findFastestPath(
      mapGraph: state.mapGraph,
      startNodeId: state.user?.currentMapLocation,
      targetNodeId: event.selectedNode?.id,
    );
    int totalTime = 0;
    for (var edge in edgesToTravel) {
      final baseTravelTime = edge.travelTimeInSeconds?.toDouble() ?? 0.0;
      totalTime += baseTravelTime.round();
    }

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      selectedNode: event.selectedNode,
      selectedEdge: null,
      edgesToTravel: edgesToTravel,
      totalTimeToTravelInSeconds: totalTime > 0 ? totalTime : null,
    ));
  }

  Future<void> _onSetSelectedEdge(
      _SetSelectedEdge event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      selectedEdge: event.selectedEdge,
      selectedNode: null,
      edgesToTravel: [],
      totalTimeToTravelInSeconds: null,
    ));
  }

  Future<void> _onTeleportToNode(
      _TeleportToNode event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    if (state.selectedNode != null && state.teleports.isNotEmpty) {
      await _itemsRepository.removeItemFromUser(
        state.user!.userId!,
        state.teleports.first,
        1,
      );
      await _userRepository.setUserLocation(
        state.user!.userId!,
        state.selectedNode!.id,
      );
      add(MapEvent.setSelectedNode(state.selectedNode));
    }

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  Future<void> _onUnselect(_Unselect event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: false,
      isError: false,
      selectedNode: null,
      selectedEdge: null,
      edgesToTravel: [],
      totalTimeToTravelInSeconds: null,
    ));
  }

  Future<void> _onTravelToNode(
      _TravelToNode event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));

    if (state.edgesToTravel.isNotEmpty) {
      await _userRepository.setUserOnTravel(
          state.user!.userId!, state.edgesToTravel);
    }

    emit(state.copyWith(
      isLoading: false,
      isError: false,
    ));
  }

  @override
  Future<void> close() async {
    await _userSub?.cancel();
    await _mapFileSub?.cancel();
    await _inventorySub?.cancel();
    return super.close();
  }
}

class _PathNode {
  final String nodeId;
  final double distance;

  const _PathNode(this.nodeId, this.distance);
}

extension on MapBloc {
  List<FaMapEdge> _findFastestPath({
    required FaMapGraph? mapGraph,
    required String? startNodeId,
    required String? targetNodeId,
  }) {
    if (mapGraph == null || startNodeId == null || targetNodeId == null) {
      return const [];
    }
    if (startNodeId == targetNodeId) {
      return const [];
    }

    final speedPowerMod = (state.loadout?.speedPowerMod ?? 1.0).clamp(1.0, 5.0);
    final edgesFromNode = mapGraph.edgesFromNode;

    final distances = <String, double>{startNodeId: 0};
    final previousEdge = <String, FaMapEdge>{};
    final queue = PriorityQueue<_PathNode>(
      (a, b) => a.distance.compareTo(b.distance),
    );

    queue.add(_PathNode(startNodeId, 0));

    while (queue.isNotEmpty) {
      final current = queue.removeFirst();
      final currentBest = distances[current.nodeId];
      if (currentBest == null || current.distance != currentBest) {
        continue;
      }
      if (current.nodeId == targetNodeId) {
        break;
      }

      final edges = edgesFromNode[current.nodeId];
      if (edges == null) {
        continue;
      }

      for (final edge in edges) {
        if (edge.isLocked) {
          continue;
        }
        final weight =
            (edge.travelTimeInSeconds ?? edge.cost ?? 1.0) / speedPowerMod;
        final nextDistance = current.distance + weight;
        final knownDistance = distances[edge.toNodeId];
        if (knownDistance == null || nextDistance < knownDistance) {
          distances[edge.toNodeId] = nextDistance;
          previousEdge[edge.toNodeId] = adjustTravelTime(edge, speedPowerMod);
          queue.add(_PathNode(edge.toNodeId, nextDistance));
        }
      }
    }

    if (!previousEdge.containsKey(targetNodeId)) {
      return const [];
    }

    final path = <FaMapEdge>[];
    var currentNodeId = targetNodeId;
    while (currentNodeId != startNodeId) {
      final edge = previousEdge[currentNodeId];
      if (edge == null) {
        return const [];
      }
      path.add(edge);
      currentNodeId = edge.fromNodeId;
    }
    return path.reversed.toList();
  }

  FaMapEdge adjustTravelTime(FaMapEdge edge, double speedPowerMod) {
    final travelTime = edge.travelTimeInSeconds;
    if (travelTime == null) {
      return edge;
    }
    return edge.copyWith(travelTimeInSeconds: travelTime / speedPowerMod);
  }
}
