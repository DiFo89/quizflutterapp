import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/users_state_notifier.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';
import 'package:quizgameflutterapp/features/scores/presentation/widgets/score_card_widget.dart';

class ScoreListWidget extends StatefulWidget {
  final List<ScoreModel> scores;
  const ScoreListWidget({super.key, required this.scores});

  @override
  State<ScoreListWidget> createState() => _ScoreListWidgetState();
}

class _ScoreListWidgetState extends State<ScoreListWidget> {
  late final List<ScoreModel> _scores;
  @override
  void initState() {
    _scores = List.from(widget.scores);
    _scores.sort((a, b) => b.score.compareTo(a.score));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: min(constraints.maxWidth, constraints.maxHeight),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: min(
                        constraints.maxHeight,
                        constraints.maxWidth,
                      ),
                    ),
                    child: Consumer(
                      builder: (context, ref, child) {
                        final List<UserModel> users = ref.watch(
                          UsersStateNotifier.userItemsProvider,
                        );
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: Utils.insertItems(
                            _scores.map((el) {
                              final int index = users.indexWhere(
                                (user) => user.id == el.userId,
                              );

                              return ScoreCardWidget(
                                date: el.date,
                                score: el.score,
                                userName: index == -1 ? '' : users[index].name,
                              );
                            }).toList(),
                            const SizedBox(height: 8),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
