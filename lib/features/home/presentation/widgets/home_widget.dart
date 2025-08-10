import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/info_dialog_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/pale_button_widget.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/screens/quiz_screen.dart';
import 'package:quizgameflutterapp/features/scores/presentation/screens/scores_screen.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: PaleButtonWidget(
                      margin: const EdgeInsets.all(16),
                      onPressed: () {
                        context.go(
                          '${GoRouter.of(context).routerDelegate.currentConfiguration.fullPath}${QuizScreen.routeName}',
                        );
                      },
                      borderRadius: 16,
                      child: Text(
                        context.localization.startGameButton,
                        style: context.textStyles.paleButton,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      Utils.showCustomDialog(
                        context,
                        InfoDialogWidget(
                          text: context.localization.rulesDescription,
                          title: context.localization.rulesTitle,
                        ),
                      );
                    },
                    constraints: const BoxConstraints(),
                    iconSize: 24,
                    splashRadius: 10,
                    style: const ButtonStyle(
                      tapTargetSize:
                          MaterialTapTargetSize.shrinkWrap, // the '2023' part
                    ),
                    padding: const EdgeInsets.all(5),
                    icon: Icon(
                      Icons.info_outline,
                      color: context.colors.mainCardIcon,
                      size: 30,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              Consumer(
                builder: (context, ref, child) {
                  return PaleButtonWidget(
                    margin: const EdgeInsets.all(16),
                    onPressed: () {
                      context.go(
                        '${GoRouter.of(context).routerDelegate.currentConfiguration.fullPath}${ScoresScreen.routeName}',
                      );
                      /*ref
                          .read(
                            SelectedUserStateNotifier
                                .selectedUserProvider
                                .notifier,
                          )
                          .accrueExperience(50);
                      final UserModel? user = ref.read(
                        SelectedUserStateNotifier.selectedUserProvider,
                      );
                      if (user != null) {
                        ref
                            .read(UsersStateNotifier.userItemsProvider.notifier)
                            .updateUser(user);
                      }*/
                    },
                    borderRadius: 16,
                    child: Text(
                      context.localization.leadersButton,
                      style: context.textStyles.paleButton,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
