import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/users_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/error_text_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/primary_button_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/text_field_widget.dart';

class RegisterDialogWidget extends StatefulWidget {
  final void Function(String login, String password) onValidPressed;

  const RegisterDialogWidget({super.key, required this.onValidPressed});

  @override
  State<RegisterDialogWidget> createState() => _RegisterDialogWidgetState();
}

class _RegisterDialogWidgetState extends State<RegisterDialogWidget>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _passwordController;
  late final TextEditingController _loginController;
  late final AnimationController _controller;
  late final Animation<double> _sizeAnimation;
  @override
  void initState() {
    _passwordController = TextEditingController();
    _loginController = TextEditingController();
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
          context.localization.registerDialogDescription,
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
                onChanged: (text) {},
                keyboardType: TextInputType.text,
                isValid: true,
                placeholder: context.localization.loginDialogLoginHint,
                controller: _loginController,
              ),
              const SizedBox(height: 16),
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
                          title: context.localization.existingLoginName,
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
                      text: context.localization.addProdileButton,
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
                              .checkLoginExisting(_loginController.text);
                          if (!val) {
                            widget.onValidPressed(
                              _loginController.text,
                              _passwordController.text,
                            );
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
