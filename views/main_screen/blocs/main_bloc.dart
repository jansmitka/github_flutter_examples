import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'main_event.dart';
part 'main_state.dart';
part 'main_bloc.freezed.dart';

enum ScreenState {
  home,
  loadout,
  collection,
  inventory,
  market,
  profile,
}

class MainBloc extends Bloc<MainEvent, MainState> {
  MainBloc() : super(const MainState()) {
    on<_Init>((event, emit) {
      emit(
        state.copyWith(
          screenState: ScreenState.home,
          isLoading: false,
          isError: false,
        ),
      );
    });

    on<_SetScreenState>((event, emit) {
      String? bgImage;

      // switch (event.screenState) {
      //   case ScreenState.loadout:
      //     bgImage = FAImages.bgLoadout;
      //     break;
      //   case ScreenState.collection:
      //     bgImage = FAImages.bgLoadout;
      //     break;
      //   case ScreenState.inventory:
      //     bgImage = FAImages.bgLoadout;
      //     break;
      //   case ScreenState.market:
      //     bgImage = FAImages.bgLoadout;
      //     break;
      //   case ScreenState.profile:
      //     bgImage = FAImages.bgLoadout;
      //     break;
      //   default:
      // }

      emit(
        state.copyWith(
          screenState: event.screenState,
          isLoading: false,
          isError: false,
          screenBgImage: bgImage,
        ),
      );
    });
  }
}
