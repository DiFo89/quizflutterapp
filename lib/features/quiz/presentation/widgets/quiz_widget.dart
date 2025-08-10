import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/error_text_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/loading_widget.dart';
import 'package:quizgameflutterapp/features/category/presentation/riverpod/categories_state_notifier.dart';
import 'package:quizgameflutterapp/features/difficulty/presentation/riverpod/difficulties_state_notifier.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/riverpod/questions_state_notifier.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/quiz_list_widget.dart';

class QuizWidget extends StatelessWidget {
  final void Function(int score) onEndGame;
  final void Function() onTrue;
  const QuizWidget({super.key, required this.onEndGame, required this.onTrue});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final questionsLoader = ref.watch(
          QuestionsStateNotifier.questionWithRelationsFutureProvider,
        );

        return questionsLoader.when(
          data: (data) {
            return QuizListWidget(
              categories: ref.watch(
                CategoriesStateNotifier.categoryItemsProvider,
              ),
              diffs: ref.watch(
                DifficultiesStateNotifier.difficultyItemsProvider,
              ),
              questions: ref.watch(
                QuestionsStateNotifier.questionItemsProvider,
              ),
              onEndGame: onEndGame,
              onTrue: onTrue,
            );
          },
          error: (error, stackTrace) {
            return ErrorTextWidget(title: error.toString());
          },
          loading: () {
            return const LoadingWidget();
          },
        );
      },
    );
  }
}
