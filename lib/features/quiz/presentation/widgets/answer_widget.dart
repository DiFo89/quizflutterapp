import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class AnswerWidget extends StatelessWidget {
  final AnimationController selectController;
  final AnimationController falseController;
  final AnimationController trueController;
  final String title;
  final VoidCallback onTap;

  const AnswerWidget({
    super.key,
    required this.falseController,
    required this.selectController,
    required this.title,
    required this.trueController,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: selectController,
      builder: (context, child) {
        return Container(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          decoration: BoxDecoration(
            color: context.colors.quizAnswerBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              width: 2,
              color:
                  Color.lerp(
                    context.colors.quizAnswerBackground,
                    context.colors.quizAnswerSelectedBorder,
                    selectController.value,
                  ) ??
                  Colors.white,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              hoverColor: context.colors.quizAnswerHover,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      title,
                      style: context.textStyles.questionAnswerTitle,
                    ),
                  ),
                  AnimatedBuilder(
                    animation: trueController,
                    builder: (context, child) {
                      return Positioned.fill(
                        child: Opacity(
                          opacity: trueController.value,
                          child: Container(
                            color: context.colors.quizAnswerTrueBackground,
                          ),
                        ),
                      );
                    },
                  ),
                  AnimatedBuilder(
                    animation: falseController,
                    builder: (context, child) {
                      return Positioned.fill(
                        child: Opacity(
                          opacity: falseController.value,
                          child: Container(
                            color: context.colors.quizAnswerFalseBackground,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
