import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/xp_appbar_widget.dart';
import 'package:quizgameflutterapp/features/home/presentation/widgets/home_widget.dart';

class HomeScreen extends StatelessWidget {
  static String subRouteName = 'home_screen';
  static String routeName = '/$subRouteName';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: XpAppbarWidget(title: context.localization.menuScreenTitle),
      body: const HomeWidget(),
    );
  }
}
