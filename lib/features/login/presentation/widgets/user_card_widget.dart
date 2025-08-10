import 'package:flutter/material.dart';

import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class UserCardWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const UserCardWidget({super.key, required this.onTap, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.colors.mainCardBackground,
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Center(
              child: Text(title, style: context.textStyles.userCardTitle),
            ),
          ),
        ),
      ),
    );
  }
}
