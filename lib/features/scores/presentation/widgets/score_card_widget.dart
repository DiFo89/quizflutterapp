import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class ScoreCardWidget extends StatelessWidget {
  final String userName;
  final int score;
  final DateTime date;
  const ScoreCardWidget({
    super.key,
    required this.date,
    required this.score,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        color: context.colors.mainCardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userName, style: context.textStyles.scoreCardName),
                  const SizedBox(height: 8),
                  Text(
                    score.toString(),
                    style: context.textStyles.scoreCardNum,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  DateFormat.yMMMd().format(date),
                  style: context.textStyles.scoreCardDate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
