import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';

class AnswersWidget extends StatelessWidget {
  final Widget Function(int index) builder;
  final int itemCount;

  const AnswersWidget({
    super.key,
    required this.builder,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: Utils.insertItems(
        List.generate(itemCount, (index) => builder(index)),
        const SizedBox(height: 8),
      ),
    );
  }
}
