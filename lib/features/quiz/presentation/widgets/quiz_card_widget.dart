import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/answer_widget.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/answers_widget.dart';

class QuizCardWidget extends StatefulWidget {
  final String questionTitle;
  final String categoryTitle;
  final String diffTitle;
  final Color diffColor;
  final List<AnswerModel> answers;
  final VoidCallback onTrue;
  final VoidCallback onFalse;

  const QuizCardWidget({
    super.key,
    required this.answers,
    required this.categoryTitle,
    required this.diffColor,
    required this.diffTitle,
    required this.questionTitle,
    required this.onFalse,
    required this.onTrue,
  });

  @override
  State<QuizCardWidget> createState() => _QuizCardWidgetState();
}

class _QuizCardWidgetState extends State<QuizCardWidget>
    with TickerProviderStateMixin {
  late final List<AnimationController> _selectedControllers;
  late final List<AnimationController> _trueControllers;
  late final List<AnimationController> _falseControllers;
  late int? _selectedAnswer;
  late final List<int> _picked;
  late final List<AnswerModel> _answers;
  late bool _trueTapped;
  @override
  void initState() {
    _selectedAnswer = null;
    _answers = List.from(widget.answers);
    _answers.shuffle();
    _selectedControllers = List.generate(
      _answers.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
        value: index == _selectedAnswer ? 1 : 0,
      ),
    );
    _trueControllers = List.generate(
      _answers.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      ),
    );
    _falseControllers = List.generate(
      _answers.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      ),
    );
    _picked = [];
    _trueTapped = false;
    super.initState();
  }

  @override
  void dispose() {
    for (var c in _selectedControllers) {
      c.dispose();
    }
    for (var c in _falseControllers) {
      c.dispose();
    }
    for (var c in _trueControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _selectAnswer(int index) {
    _selectedAnswer = index;
    for (int i = 0; i < _selectedControllers.length; i++) {
      if (index != i) {
        _selectedControllers[i].reverse();
      } else {
        _selectedControllers[i].forward();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: widget.diffColor,
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                widget.diffTitle,
                style: context.textStyles.quizDifficultyTitle,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: context.colors.questionPanelBackground,
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                widget.categoryTitle,
                style: context.textStyles.quizCategoryTitle,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: context.colors.questionPanelBackground,
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.questionTitle,
                      style: context.textStyles.questionTitle,
                    ),
                    const SizedBox(height: 8),
                    Icon(
                      Icons.question_mark_rounded,
                      color: context.colors.questionIcon,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          AnswersWidget(
            builder: (index) {
              return SizedBox(
                width: double.infinity,
                child: AnswerWidget(
                  falseController: _falseControllers[index],
                  selectController: _selectedControllers[index],
                  title: _answers[index].text,
                  trueController: _trueControllers[index],
                  onTap: () {
                    if (_picked.contains(index) || _trueTapped) {
                      return;
                    }
                    _selectAnswer(index);
                    if (_answers[index].isRight) {
                      _trueTapped = true;
                      _trueControllers[index].forward();
                      widget.onTrue();
                    } else {
                      _falseControllers[index].forward();
                      widget.onFalse();
                    }
                    _picked.add(index);
                  },
                ),
              );
            },
            itemCount: _answers.length,
          ),
        ],
      ),
    );
  }
}
