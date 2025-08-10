import 'package:flutter/widgets.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class InfoDialogWidget extends StatelessWidget {
  final String title;
  final String text;
  const InfoDialogWidget({super.key, required this.text, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: context.textStyles.dialogTitle),
          const SizedBox(height: 32),
          Text(text, style: context.textStyles.dialogDescription),
        ],
      ),
    );
  }
}
