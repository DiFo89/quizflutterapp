import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';
import 'package:quizgameflutterapp/features/login/presentation/widgets/login_dialog_widget.dart';
import 'package:quizgameflutterapp/features/login/presentation/widgets/user_card_widget.dart';

class UsersWidget extends StatelessWidget {
  final List<UserModel> userList;
  final void Function(UserModel user) onTap;

  const UsersWidget({super.key, required this.onTap, required this.userList});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 160,
        mainAxisExtent: 70,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return Consumer(
          builder: (context, ref, wdgt) {
            return UserCardWidget(
              onTap: () {
                Utils.showCustomDialog(
                  context,
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: LoginDialogWidget(
                      login: userList[index].name,
                      onValidPressed: () {
                        ref
                            .read(
                              SelectedUserStateNotifier
                                  .selectedUserProvider
                                  .notifier,
                            )
                            .setUser(userList[index]);
                      },
                    ),
                  ),
                );
              },
              title: userList[index].name,
            );
          },
        );
      },
      itemCount: userList.length,
    );
  }
}
