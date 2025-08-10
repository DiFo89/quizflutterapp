import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class ErrorTextWidget extends StatelessWidget {
  final String title;
  const ErrorTextWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.colors.errorBackgorund,
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Padding(padding: const EdgeInsets.all(16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.error_outline, color: context.colors.errorIcon, size: 30,), const SizedBox(width: 12,),
        Text(title, style: context.textStyles.baseError),
      ],),),
    );
  }
}
