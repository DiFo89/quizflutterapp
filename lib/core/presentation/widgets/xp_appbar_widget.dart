import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/config/utils/utils.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/base_appbar_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/logout_dialog_widget.dart';
import 'package:quizgameflutterapp/core/presentation/widgets/lvl_bar_widget.dart';

class XpAppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onPop;
  final void Function(void Function(VoidCallback veforeLogout) showLogout)?
  onLogout;
  const XpAppbarWidget({
    super.key,
    required this.title,
    this.onPop,
    this.onLogout,
  });
  void _logout(BuildContext context, WidgetRef ref, [VoidCallback? onLogout]) {
    Utils.showCustomDialog(
      context,
      Padding(
        padding: const EdgeInsets.all(16),
        child: LogoutDialogWidget(
          onTap: () {
            if (onLogout != null) {
              onLogout();
            }
            ref
                .read(SelectedUserStateNotifier.selectedUserProvider.notifier)
                .clearUser();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, wdgt) {
        return BaseAppbarWidget(
          onPop: onPop,
          title: title,
          suffix: IconButton(
            onPressed: () {
              if (onLogout != null) {
                onLogout!((before) {
                  _logout(context, ref, before);
                });
              } else {
                _logout(context, ref);
              }
            },
            constraints: const BoxConstraints(),
            iconSize: 24,
            splashRadius: 10,
            style: const ButtonStyle(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            padding: const EdgeInsets.all(5),
            icon: Icon(
              Icons.logout,
              color: context.colors.appBarIcon,
              size: 24,
            ),
          ),
          bottom: Consumer(
            builder: (context, ref, wdgt) {
              return LvlBarWidget(
                progress: ref.read(
                  SelectedUserStateNotifier.currentLvlPregressProvider,
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(200);
}
