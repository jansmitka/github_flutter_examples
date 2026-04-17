import 'package:fantarise/src/domain/models/fa_user.dart';
import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';
import 'package:fantarise/src/settings/navigation_service.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/main_screen/blocs/main_bloc.dart';
import 'package:fantarise/src/views/missions_screen/application/bloc/missions_bloc.dart';
import 'package:fantarise/src/views/missions_screen/presentation/containers/mission_container.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:fantarise/src/widgetbook/wrappers/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MissionsScreen extends StatefulWidget {
  final FAUser user;
  const MissionsScreen({
    super.key,
    required this.user,
  });

  @override
  State<MissionsScreen> createState() => _MissionsScreenState();
}

class _MissionsScreenState extends State<MissionsScreen>
    with SingleTickerProviderStateMixin {
  late final MissionsBloc bloc = getIt<MissionsBloc>();
  final navigator = getIt<NavigationService>();

  @override
  void initState() {
    super.initState();
    bloc.add(MissionsEvent.init(
      widget.user,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return FAScreenWrapper(
      screenName: 'missions_screen',
      title: Loc.of(context).missionsScreenTitle,
      useExpanded: false,
      useScrollable: false,
      useBgColor: true,
      canBack: true,
      child: BlocProvider.value(
        value: bloc,
        child: BlocBuilder<MissionsBloc, MissionsState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    color: FAColors.primaryColor,
                  ),
                ),
              );
            }
            if (state.playersMissions.isEmpty) {
              return Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const FaImage(
                      FAImages.questCommon,
                      width: 100,
                      height: 100,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      Loc.of(context).noMissionsTitle,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          // fontStyle: FontStyle.italic,
                          ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      Loc.of(context).noMissionsDesc,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    PrimaryTextButton(
                      isExpanded: false,
                      label: Loc.of(context).noMissionsBtn,
                      onTap: () => navigator
                          .navigateToMainScreenState(ScreenState.inventory),
                    )
                  ],
                ),
              );
            }
            return Stack(
              children: [
                ListView.builder(
                  primary: false,
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemCount: state.playersMissions.length,
                  itemBuilder: (context, index) {
                    final mission = state.playersMissions[index];

                    return MissionContainer(
                      mission: mission,
                      user: state.user!,
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
