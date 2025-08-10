import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class PrimaryButtonWidget extends StatelessWidget {
  final String text;
  final EdgeInsets margin;
  final VoidCallback onPressed;
  final TextStyle textStyle;
  final double borderRadius;
  const PrimaryButtonWidget({
    super.key,
    required this.text,
    required this.margin,
    required this.onPressed,
    required this.textStyle,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.primaryButtonBackground,
        overlayColor: context.colors.primaryButtonOverlay,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Padding(padding: margin, child: Text(text, style: textStyle)),
    );
  }
}
