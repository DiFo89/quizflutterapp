import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/users_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/error_text_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/loading_widget.dart';
import 'package:quizgameflutterapp/features/scores/presentation/riverpod/scores_state_notifier.dart';
import 'package:quizgameflutterapp/features/scores/presentation/widgets/score_list_widget.dart';

class ScoresWidget extends StatelessWidget {
  const ScoresWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final scoreLoader = ref.watch(
          UsersStateNotifier.usersScoresFutureProvider,
        );
        return scoreLoader.when(
          data: (data) {
            return ScoreListWidget(
              scores: ref.watch(ScoresStateNotifier.scoreItemsProvider),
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
