import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/users_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/error_text_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/primary_button_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/text_field_widget.dart';

class LoginDialogWidget extends StatefulWidget {
  final String login;
  final VoidCallback onValidPressed;

  const LoginDialogWidget({
    super.key,
    required this.login,
    required this.onValidPressed,
  });

  @override
  State<LoginDialogWidget> createState() => _LoginDialogWidgetState();
}

class _LoginDialogWidgetState extends State<LoginDialogWidget>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _passwordController;
  late final AnimationController _controller;
  late final Animation<double> _sizeAnimation;
  @override
  void initState() {
    _passwordController = TextEditingController();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _sizeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.localization.loginDialogDescription,
          style: context.textStyles.dialogDescription,
        ),
        const SizedBox(height: 32),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFieldWidget(
                isObscure: true,
                onChanged: (text) {},
                keyboardType: TextInputType.text,
                isValid: false,
                placeholder: context.localization.loginDialogPasswordHint,
                controller: _passwordController,
              ),
              const SizedBox(height: 16),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return SizeTransition(
                    sizeFactor: _sizeAnimation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ErrorTextWidget(
                          title: context.localization.incorrectPassword,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  );
                },
              ),
              Consumer(
                builder: (context, ref, child) {
                  return Center(
                    child: PrimaryButtonWidget(
                      text: context.localization.logInButton,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final bool val = await ref
                              .read(
                                UsersStateNotifier.userItemsProvider.notifier,
                              )
                              .isCorrectPassword(
                                widget.login,
                                _passwordController.text,
                              );
                          if (val) {
                            widget.onValidPressed();
                          } else {
                            _controller.forward();
                          }
                        }
                      },
                      textStyle: context.textStyles.primaryButton,
                      borderRadius: 16,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
