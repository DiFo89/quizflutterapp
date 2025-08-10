import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/xp_appbar_widget.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/exit_dialog.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/quiz_widget.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/presentation/riverpod/scores_state_notifier.dart';

class QuizScreen extends StatefulWidget {
  static String subRouteName = 'quiz_screen';
  static String routeName = '/$subRouteName';

  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late int _score;
  @override
  void initState() {
    _score = 0;
    super.initState();
  }

  Future<void> _createScore(WidgetRef ref) async {
    final UserModel? user = ref.read(
      SelectedUserStateNotifier.selectedUserProvider,
    );
    if (user == null) {
      return;
    }
    ref
        .read(ScoresStateNotifier.scoreItemsProvider.notifier)
        .addScore(
          NewScoreModel(score: _score, userId: user.id, date: DateTime.now()),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        return Scaffold(
          backgroundColor: context.colors.background,
          appBar: XpAppbarWidget(
            title: context.localization.quizScreenTitle,
            onPop: () {
              Utils.showCustomDialog(
                context,
                ExitDialog(
                  onSubmit: () {
                    _createScore(ref);
                    context.pop();
                    context.pop();
                  },
                ),
              );
            },
            onLogout: (logout) {
              Utils.showCustomDialog(
                context,
                ExitDialog(
                  onSubmit: () {
                    logout(() {
                      _createScore(ref);
                    });
                  },
                ),
              );
            },
          ),
          body: QuizWidget(
            onEndGame: (score) {
              _createScore(ref);
            },
            onTrue: () {
              _score++;
            },
          ),
        );
      },
    );
  }
}
