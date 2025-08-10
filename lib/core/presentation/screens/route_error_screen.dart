import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class RouteErrorScreen extends StatelessWidget {
  final GoRouterState state;

  const RouteErrorScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSurface,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${context.localization.error}: ${state.error == null ? context.localization.routeNotFound : state.error!.message}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      style: Theme.of(context).textTheme.labelLarge,
                      text: '${context.localization.backTo} ',
                    ),
                    TextSpan(
                      text: state.error.toString(),
                      style: context.textStyles.routeErrorScreenLink,
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () async {
                              //context.go(HomeScreen.routeName);
                            },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
