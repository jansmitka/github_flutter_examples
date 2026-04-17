import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_ability.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_creatures.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_game_config.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/creatures_repository.dart';
import 'package:fantarise/src/domain/repositories/game_config_repository.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';

enum AbilityManagementMode { add, remove }

abstract class AbilityManagementEvent {
  const AbilityManagementEvent();
}

class AbilityManagementInitialized extends AbilityManagementEvent {
  final FAUser? user;
  final FaLoadout? activeLoadout;
  final FaGameConfig? gameConfig;

  const AbilityManagementInitialized({
    required this.user,
    required this.activeLoadout,
    required this.gameConfig,
  });
}

class AbilityManagementCreatureSelected extends AbilityManagementEvent {
  final FaCreature creature;

  const AbilityManagementCreatureSelected(this.creature);
}

class AbilityManagementAbilitySelected extends AbilityManagementEvent {
  final FaAbility ability;

  const AbilityManagementAbilitySelected(this.ability);
}

class AbilityManagementState {
  static const _sentinel = Object();

  final AbilityManagementMode mode;
  final bool isLoading;
  final bool isSubmitting;
  final bool isError;
  final bool isDone;
  final String userId;
  final String? errorMessage;
  final FaGameConfig? gameConfig;
  final FaLoadout? loadout;
  final FaCreature? selectedCreature;
  final List<FaCreature> creatures;
  final List<FaAbility> abilities;

  const AbilityManagementState({
    required this.mode,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isError = false,
    this.isDone = false,
    this.userId = '',
    this.errorMessage,
    this.gameConfig,
    this.loadout,
    this.selectedCreature,
    this.creatures = const <FaCreature>[],
    this.abilities = const <FaAbility>[],
  });

  factory AbilityManagementState.initial(AbilityManagementMode mode) {
    return AbilityManagementState(mode: mode);
  }

  AbilityManagementState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    bool? isError,
    bool? isDone,
    String? userId,
    Object? errorMessage = _sentinel,
    Object? gameConfig = _sentinel,
    Object? loadout = _sentinel,
    Object? selectedCreature = _sentinel,
    List<FaCreature>? creatures,
    List<FaAbility>? abilities,
  }) {
    return AbilityManagementState(
      mode: mode,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isError: isError ?? this.isError,
      isDone: isDone ?? this.isDone,
      userId: userId ?? this.userId,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
      gameConfig: identical(gameConfig, _sentinel)
          ? this.gameConfig
          : gameConfig as FaGameConfig?,
      loadout:
          identical(loadout, _sentinel) ? this.loadout : loadout as FaLoadout?,
      selectedCreature: identical(selectedCreature, _sentinel)
          ? this.selectedCreature
          : selectedCreature as FaCreature?,
      creatures: creatures ?? this.creatures,
      abilities: abilities ?? this.abilities,
    );
  }
}

class AbilityManagementBloc
    extends Bloc<AbilityManagementEvent, AbilityManagementState> {
  final _creaturesRepository = getIt<CreaturesRepository>();
  final _loadoutRepository = getIt<LoadoutRepository>();
  final _configRepository = getIt<GameConfigRepository>();

  AbilityManagementBloc({
    required AbilityManagementMode mode,
  }) : super(AbilityManagementState.initial(mode)) {
    on<AbilityManagementInitialized>(_onInitialized);
    on<AbilityManagementCreatureSelected>(_onCreatureSelected);
    on<AbilityManagementAbilitySelected>(_onAbilitySelected);
  }

  Future<void> _onInitialized(
    AbilityManagementInitialized event,
    Emitter<AbilityManagementState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      isSubmitting: false,
      isError: false,
      isDone: false,
      errorMessage: null,
      selectedCreature: null,
      abilities: const <FaAbility>[],
    ));

    try {
      final userId = event.user?.userId ?? '';
      if (userId.isEmpty) {
        throw StateError('Unable to resolve the current user.');
      }

      final gameConfig = event.gameConfig ??
          _configRepository.getConfig() ??
          await _configRepository.load();

      var activeLoadout = event.activeLoadout;
      if (activeLoadout == null) {
        final activeLoadoutId = event.user?.activeLoadoutId ?? '';
        if (activeLoadoutId.isNotEmpty) {
          final loadoutResult =
              await _loadoutRepository.getUserLoadout(userId, activeLoadoutId);
          if (loadoutResult.isError || loadoutResult.value == null) {
            throw StateError(
              loadoutResult.errorCode ?? 'Unable to load the active loadout.',
            );
          }
          activeLoadout = loadoutResult.value!;
        }
      }

      emit(state.copyWith(
        isLoading: false,
        isSubmitting: false,
        isError: false,
        isDone: false,
        userId: userId,
        gameConfig: gameConfig,
        loadout: activeLoadout,
        creatures: _sortedCreatures(activeLoadout?.creatures ?? const []),
        abilities: const <FaAbility>[],
        selectedCreature: null,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isSubmitting: false,
        isError: true,
        isDone: false,
        errorMessage: _normalizeError(e),
      ));
    }
  }

  void _onCreatureSelected(
    AbilityManagementCreatureSelected event,
    Emitter<AbilityManagementState> emit,
  ) {
    emit(state.copyWith(
      selectedCreature: event.creature,
      abilities: _buildAbilitiesForCreature(
        mode: state.mode,
        creature: event.creature,
        gameConfig: state.gameConfig,
      ),
      isError: false,
      errorMessage: null,
    ));
  }

  Future<void> _onAbilitySelected(
    AbilityManagementAbilitySelected event,
    Emitter<AbilityManagementState> emit,
  ) async {
    final creature = state.selectedCreature;
    if (creature == null || state.userId.isEmpty || state.isSubmitting) {
      return;
    }

    emit(state.copyWith(
      isSubmitting: true,
      isError: false,
      errorMessage: null,
    ));

    try {
      final result = state.mode == AbilityManagementMode.add
          ? await _creaturesRepository.addAbilityToCreature(
              state.userId,
              creature,
              event.ability,
            )
          : await _creaturesRepository.removeAbilityFromCreature(
              state.userId,
              creature,
              event.ability,
            );

      if (result.isError) {
        throw StateError(
          result.errorCode ??
              'Unable to ${state.mode == AbilityManagementMode.add ? "add" : "remove"} ability.',
        );
      }

      emit(state.copyWith(
        isSubmitting: false,
        isDone: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        isError: true,
        errorMessage: _normalizeError(e),
      ));
    }
  }

  List<FaCreature> _sortedCreatures(List<FaCreature> creatures) {
    final sorted = List<FaCreature>.from(creatures);
    sorted.sort((a, b) => a.slotIndex.compareTo(b.slotIndex));
    return List<FaCreature>.unmodifiable(sorted);
  }

  List<FaAbility> _buildAbilitiesForCreature({
    required AbilityManagementMode mode,
    required FaCreature creature,
    required FaGameConfig? gameConfig,
  }) {
    final abilities = mode == AbilityManagementMode.add
        ? List<FaAbility>.from(gameConfig?.abilities ?? const <FaAbility>[])
        : List<FaAbility>.from(creature.abilities);

    abilities.sort((a, b) {
      final rarityCompare = b.rarity.index.compareTo(a.rarity.index);
      if (rarityCompare != 0) {
        return rarityCompare;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    return List<FaAbility>.unmodifiable(abilities);
  }

  String _normalizeError(Object error) {
    final raw = error.toString().trim();
    if (raw.startsWith('Bad state: ')) {
      return raw.replaceFirst('Bad state: ', '');
    }
    return raw;
  }
}
