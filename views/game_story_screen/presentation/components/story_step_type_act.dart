import 'package:fantarise/src/views/game_story_screen/application/bloc/game_story_bloc.dart';
import 'package:fantarise/src/views/game_story_screen/presentation/widgets/story_image.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoryStepTypeAct extends StatefulWidget {
  const StoryStepTypeAct({super.key});

  @override
  State<StoryStepTypeAct> createState() => _StoryStepTypeActState();
}

class _StoryStepTypeActState extends State<StoryStepTypeAct> {
  bool _showTitle = false;
  bool _showSubtitle = false;
  bool _showButton = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        _showTitle = true;
      });
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() {
        _showSubtitle = true;
      });
    });
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() {
        _showButton = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameStoryBloc, GameStoryState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            if (_showButton) {
              context.read<GameStoryBloc>().add(
                    const GameStoryEvent.proggressToNextPhase(),
                  );
            }
          },
          child: Stack(
            children: [
              GameStoryImageContainer(
                image: state.selectedStoryStep?.backgroundImage ?? '',
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedOpacity(
                      opacity: _showTitle ? 1 : 0,
                      duration: const Duration(milliseconds: 1000),
                      child: Text(
                        state.selectedStoryStep?.title ?? '',
                        style:
                            Theme.of(context).textTheme.displayLarge!.copyWith(
                                  // fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    AnimatedOpacity(
                      opacity: _showSubtitle ? 1 : 0,
                      duration: const Duration(milliseconds: 1000),
                      child: Text(
                        state.selectedStoryStep?.subtitle ?? '',
                        style:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.selectedStoryStep?.buttonLabelId != null)
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedOpacity(
                        opacity: _showButton ? 1 : 0,
                        duration: const Duration(milliseconds: 1000),
                        child: PrimaryTextButton(
                          label: state.selectedStoryStep?.buttonLabelId ?? '',
                          onTap: () => context.read<GameStoryBloc>().add(
                                const GameStoryEvent.proggressToNextPhase(),
                              ),
                          isExpanded: false,
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      )
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
