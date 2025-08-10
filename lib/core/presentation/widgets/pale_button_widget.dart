import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class PaleButtonWidget extends StatelessWidget {
  final Widget child;
  final EdgeInsets margin;
  final VoidCallback onPressed;
  final double borderRadius;
  const PaleButtonWidget({
    super.key,
    required this.child,
    required this.margin,
    required this.onPressed,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.mainButtonBackground,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Padding(padding: margin, child: child),
    );
  }
}
