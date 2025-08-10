import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/users_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/error_text_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/loading_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/pale_button_widget.dart';
import 'package:quizgameflutterapp/features/login/presentation/widgets/register_dialog_widget.dart';
import 'package:quizgameflutterapp/features/login/presentation/widgets/users_widget.dart';

class LoginWidget extends StatelessWidget {
  const LoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Consumer(
            builder: (context, ref, child) {
              final userLoader = ref.watch(
                UsersStateNotifier.usersFutureProvider,
              );
              return userLoader.when(
                data: (data) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.localization.selectProfileTitle,
                            style: context.textStyles.loginSelectTitle,
                          ),
                          Consumer(
                            builder: (context, ref, child) {
                              return PaleButtonWidget(
                                margin: const EdgeInsets.all(8),
                                onPressed: () {
                                  Utils.showCustomDialog(
                                    context,
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: RegisterDialogWidget(
                                        onValidPressed: (
                                          login,
                                          password,
                                        ) async {
                                          final response = await ref
                                              .read(
                                                UsersStateNotifier
                                                    .userItemsProvider
                                                    .notifier,
                                              )
                                              .createUser(
                                                NewUserModel(
                                                  name: login,
                                                  password: password,
                                                ),
                                              );

                                          if (context.mounted) {
                                            context.pop();
                                          }

                                          // ignore: unused_result
                                          ref.refresh(
                                            UsersStateNotifier
                                                .usersFutureProvider,
                                          );

                                          if (response.data == null) {
                                            return;
                                          }

                                          ref
                                              .read(
                                                SelectedUserStateNotifier
                                                    .selectedUserProvider
                                                    .notifier,
                                              )
                                              .setUser(response.data!);
                                        },
                                      ),
                                    ),
                                  );
                                },
                                borderRadius: 16,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      context.localization.addProdileButton,
                                      style:
                                          context.textStyles.userAddButtonTitle,
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(
                                      Icons.add,
                                      size: 24,
                                      color: context.colors.mainButtonIcon,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),
                      UsersWidget(
                        onTap: (user) {},
                        userList: ref.watch(
                          UsersStateNotifier.userItemsProvider,
                        ),
                      ),
                    ],
                  );
                },
                error: (error, stackTrace) {
                  return ErrorTextWidget(title: error.toString());
                },
                loading: () {
                  return const LoadingWidget();
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
