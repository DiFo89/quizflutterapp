import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class EndDialogWidget extends StatelessWidget {
  const EndDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        context.localization.quizQuestionEnd,
        style: context.textStyles.dialogDescription,
      ),
    );
  }
}
