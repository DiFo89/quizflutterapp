import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/base_appbar_widget.dart';
import 'package:quizgameflutterapp/features/login/presentation/widgets/login_widget.dart';

class LoginScreen extends StatelessWidget {
  static String subRouteName = 'login_screen';
  static String routeName = '/$subRouteName';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: BaseAppbarWidget(title: context.localization.loginScreenTitle),
      body: const LoginWidget(),
    );
  }
}
