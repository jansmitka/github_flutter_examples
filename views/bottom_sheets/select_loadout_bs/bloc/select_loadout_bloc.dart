import 'package:bloc/bloc.dart';
import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/domain/models/inner_db/fa_loadout.dart';
import 'package:fantarise/src/domain/repositories/loadout_repository.dart';
import 'package:fantarise/src/settings/constants/seraphite_cost.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'select_loadout_event.dart';
part 'select_loadout_state.dart';
part 'select_loadout_bloc.freezed.dart';

class SelectLoadoutBloc extends Bloc<SelectLoadoutEvent, SelectLoadoutState> {
  final _loadoutRepo = getIt<LoadoutRepository>();
  SelectLoadoutBloc() : super(const SelectLoadoutState()) {
    on<_Init>(_onInit);
    on<_SelectLoadout>(_onSelectLoadout);
    on<_RenameLoadout>(_onRenameLoadout);
    on<_BuyLoadout>(_onBuyLoadout);
  }

  Future<void> _onInit(_Init event, Emitter<SelectLoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
      user: event.user,
    ));

    final loadouts = await _loadoutRepo.getUserLoadouts(event.user.userId!);

    emit(state.copyWith(
      isLoading: false,
      isError: false,
      loadouts: loadouts,
    ));
  }

  Future<void> _onSelectLoadout(
      _SelectLoadout event, Emitter<SelectLoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));
    final result = await _loadoutRepo.switchLoadout(
      state.user!.userId!,
      event.loadout.id,
    );

    emit(state.copyWith(
      isLoading: false,
      isError: result.isError,
    ));
  }

  Future<void> _onRenameLoadout(
      _RenameLoadout event, Emitter<SelectLoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));
    final result = await _loadoutRepo.renameLoadout(
      state.user!.userId!,
      event.loadout.id,
      event.name,
    );
    emit(state.copyWith(
      isLoading: false,
      isError: result.isError,
      loadouts: result.isSuccess
          ? state.loadouts
              .map((loadout) => loadout.id == event.loadout.id
                  ? loadout.copyWith(name: event.name)
                  : loadout)
              .toList()
          : state.loadouts,
    ));
  }

  Future<void> _onBuyLoadout(
      _BuyLoadout event, Emitter<SelectLoadoutState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      isError: false,
    ));
    final result = await _loadoutRepo.buyLoadout(
      state.user!.userId!,
      SeraphiteCost.loadoutSlot,
      'Loadout ${state.loadouts.length + 1}',
    );
    emit(state.copyWith(
      isLoading: false,
      isError: result.isError,
    ));
  }
}
