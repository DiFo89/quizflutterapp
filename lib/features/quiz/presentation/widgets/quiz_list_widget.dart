import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/config/data/data_store.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:quizgameflutterapp/features/home/presentation/screens/home_screen.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/end_dialog_widget.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/loss_dialog_widget.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/widgets/quiz_card_widget.dart';

import '../../../../core/domain/models/user_model.dart';
import '../../../../core/presentation/riverpod/selected_user_state_notifier.dart';
import '../../../../core/presentation/riverpod/users_state_notifier.dart';

class QuizListWidget extends StatefulWidget {
  final List<QuestionModel> questions;
  final List<CategoryModel> categories;
  final List<DifficultyModel> diffs;
  final VoidCallback onTrue;
  final void Function(int score) onEndGame;

  const QuizListWidget({
    super.key,
    required this.categories,
    required this.diffs,
    required this.questions,
    required this.onEndGame,
    required this.onTrue,
  });

  @override
  State<QuizListWidget> createState() => _QuizListWidgetState();
}

class _QuizListWidgetState extends State<QuizListWidget> {
  late final List<QuestionModel> _questions;
  late int _missCnt;
  late final PageController _pageController;
  @override
  void initState() {
    _questions = List.from(widget.questions);
    _pageController = PageController();
    _questions.shuffle();
    _missCnt = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        return Stack(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  context.localization.quizMissCountTitle(
                    DataStore.maxMiss - _missCnt,
                  ),
                  style: context.textStyles.quizMissCountTitle,
                ),
              ),
            ),
            PageView.builder(
              physics: const NeverScrollableScrollPhysics(),
              controller: _pageController,
              itemBuilder: (context, index) {
                final int category = widget.categories.indexWhere(
                  (el) => el.id == _questions[index].categoryId,
                );
                final int diff = widget.diffs.indexWhere((element) {
                  return element.id == _questions[index].difficultyId;
                });
                return Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: min(
                            constraints.maxHeight,
                            constraints.maxWidth,
                          ),
                        ),
                        child: QuizCardWidget(
                          answers: _questions[index].answers,
                          categoryTitle:
                              category == -1
                                  ? ''
                                  : widget.categories[category].name,
                          diffColor:
                              diff == -1
                                  ? Colors.white
                                  : widget.diffs[diff].color,
                          diffTitle: diff == -1 ? '' : widget.diffs[diff].name,
                          questionTitle: _questions[index].text,
                          onTrue: () {
                            widget.onTrue();
                            ref
                                .read(
                                  SelectedUserStateNotifier
                                      .selectedUserProvider
                                      .notifier,
                                )
                                .accrueExperience(
                                  (DataStore.easeQuestionExp *
                                          (diff == -1
                                                  ? 1
                                                  : widget.diffs[diff].expScale)
                                              .toDouble())
                                      .toInt(),
                                );
                            final UserModel? user = ref.read(
                              SelectedUserStateNotifier.selectedUserProvider,
                            );
                            if (user != null) {
                              ref
                                  .read(
                                    UsersStateNotifier
                                        .userItemsProvider
                                        .notifier,
                                  )
                                  .updateUser(user);
                            }
                            if (index == _questions.length - 1) {
                              Utils.showCustomDialog(
                                context,
                                const EndDialogWidget(),
                                () {
                                  widget.onEndGame(index + 1);
                                  context.pop();
                                },
                              );
                            } else {
                              Future.delayed(
                                const Duration(milliseconds: 1000),
                                () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 500),
                                    curve: Curves.easeOut,
                                  );
                                },
                              );
                            }
                          },
                          onFalse: () {
                            setState(() {
                              _missCnt++;
                            });
                            if (_missCnt >= DataStore.maxMiss) {
                              Utils.showCustomDialog(
                                context,
                                LossDialogWidget(count: index),
                                () {
                                  widget.onEndGame(index);
                                  context.go(HomeScreen.routeName);
                                },
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
                );
              },
              itemCount: _questions.length,
            ),
          ],
        );
      },
    );
  }
}
