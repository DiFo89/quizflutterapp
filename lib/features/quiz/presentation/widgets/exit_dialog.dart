import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/primary_button_widget.dart';

class ExitDialog extends StatelessWidget {
  final VoidCallback onSubmit;
  const ExitDialog({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.localization.quizExitWarning,
            style: context.textStyles.dialogDescription,
          ),
          const SizedBox(height: 16),
          PrimaryButtonWidget(
            text: context.localization.quizExitWarningButton,
            margin: const EdgeInsets.all(16),
            onPressed: onSubmit,
            textStyle: context.textStyles.primaryButton,
            borderRadius: 16,
          ),
        ],
      ),
    );
  }
}
