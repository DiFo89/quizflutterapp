import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/xp_appbar_widget.dart';
import 'package:quizgameflutterapp/features/scores/presentation/widgets/scores_widget.dart';

class ScoresScreen extends StatelessWidget {
  static String subRouteName = 'scores_screen';
  static String routeName = '/$subRouteName';

  const ScoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: XpAppbarWidget(title: context.localization.scoreScreenTitle),
      body: const ScoresWidget(),
    );
  }
}
