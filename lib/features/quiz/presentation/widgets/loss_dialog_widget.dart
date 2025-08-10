import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class LossDialogWidget extends StatelessWidget {
  final int count;
  const LossDialogWidget({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            context.localization.quizLossDescription,
            style: context.textStyles.dialogDescription,
          ),
          const SizedBox(height: 8),
          Text(
            context.localization.quizLossResult(count),
            style: context.textStyles.dialogDescription,
          ),
        ],
      ),
    );
  }
}
