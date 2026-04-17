import 'dart:ui';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:fantarise/src/domain/models/fa_story_scene.dart';
import 'package:fantarise/src/settings/get_it_setup.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/game_story_screen/application/bloc/game_story_bloc.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/components/story_step_type_act.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/components/story_step_type_monolog.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/widgets/story_text.dart';
import 'package:fantarise/src/widgetbook/images/fa_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GameStoryScreen extends StatefulWidget {
  const GameStoryScreen({
    super.key,
  });

  @override
  State<GameStoryScreen> createState() => _GameStoryScreenState();
}

class _GameStoryScreenState extends State<GameStoryScreen> {
  late final GameStoryBloc bloc = getIt<GameStoryBloc>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FAColors.generalBg,
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      // floatingActionButton: GestureDetector(
      //   onTap: () => Navigator.pop(context),
      //   child: Container(
      //     width: 45,
      //     height: 45,
      //     decoration: BoxDecoration(
      //       color: FAColors.greyPrimary.withAlpha(100),
      //       borderRadius: BorderRadius.circular(
      //         50,
      //       ),
      //     ),
      //     child: const Center(
      //       child: Icon(
      //         Icons.arrow_back,
      //         color: FAColors.primaryColor,
      //         size: 25,
      //       ),
      //     ),
      //   ),
      // ),
      body: BlocListener<GameStoryBloc, GameStoryState>(
        listenWhen: (previous, current) =>
            (previous.isCompleted != current.isCompleted) &&
            current.isCompleted == true,
        listener: (context, state) {
          Navigator.pop(context);
        },
        child: BlocBuilder<GameStoryBloc, GameStoryState>(
          builder: (context, state) {
            if (state.selectedStory == null ||
                state.selectedStoryStep == null) {
              return const SizedBox.shrink();
            }
            return GestureDetector(
              onTap: () {
                if (state.selectedStoryStep?.type != StorySceneStepType.act) {
                  bloc.add(const GameStoryEvent.proggressToNextPhase());
                }
              },
              child: getStoryTypeContainer(state.selectedStoryStep!),
            );
          },
        ),
      ),
    );
  }
}

Widget getStoryTypeContainer(FaStorySceneStep step) {
  switch (step.type) {
    case StorySceneStepType.act:
      return const StoryStepTypeAct();
    case StorySceneStepType.monolog:
      return const StoryStepTypeMonolog();
  }
}
