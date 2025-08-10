import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/primary_button_widget.dart';

class LogoutDialogWidget extends StatelessWidget {
  final VoidCallback onTap;

  const LogoutDialogWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.localization.logoutDialogDescription,
          style: context.textStyles.dialogDescription,
        ),
        const SizedBox(height: 32),
        Center(
          child: PrimaryButtonWidget(
            text: context.localization.logoutButton,
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            onPressed: onTap,
            textStyle: context.textStyles.primaryButton,
            borderRadius: 16,
          ),
        ),
      ],
    );
  }
}
