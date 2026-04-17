import 'package:fantarise/src/views/game_story_screen/application/bloc/game_story_bloc.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/widgets/story_image.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/widgets/story_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoryStepTypeMonolog extends StatefulWidget {
  const StoryStepTypeMonolog({super.key});

  @override
  State<StoryStepTypeMonolog> createState() => _StoryStepTypeMonologState();
}

class _StoryStepTypeMonologState extends State<StoryStepTypeMonolog> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameStoryBloc, GameStoryState>(
      builder: (context, state) {
        return Stack(
          children: [
            GameStoryImageContainer(
              image: state.selectedStoryStepPhase?.image ?? '',
            ),
            Positioned(
              bottom: 50,
              right: 12,
              left: 12,
              child: Column(
                children: [
                  GameStoryTextWidget(
                      text: state.selectedStoryStepPhase?.text ?? ''),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
