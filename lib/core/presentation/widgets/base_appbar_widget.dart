import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class BaseAppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? suffix;
  final Widget? bottom;
  final VoidCallback? onPop;
  const BaseAppbarWidget({
    super.key,
    required this.title,
    this.suffix,
    this.bottom,
    this.onPop,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.appBarBackground,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 1,
                        child:
                            context.canPop()
                                ? Align(
                                  alignment: Alignment.centerLeft,
                                  child: IconButton(
                                    onPressed: () {
                                      if (onPop != null) {
                                        onPop!();
                                      } else {
                                        context.pop();
                                      }
                                    },
                                    constraints: const BoxConstraints(),
                                    iconSize: 24,
                                    splashRadius: 10,
                                    style: const ButtonStyle(
                                      tapTargetSize:
                                          MaterialTapTargetSize
                                              .shrinkWrap, // the '2023' part
                                    ),
                                    padding: const EdgeInsets.all(5),
                                    icon: Icon(
                                      Icons.arrow_back,
                                      color: context.colors.appBarIcon,
                                      size: 24,
                                    ),
                                  ),
                                )
                                : const SizedBox(),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: const Alignment(0, 0),
                          child: Text(
                            title,
                            style: context.textStyles.appBarTitle,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child:
                            suffix != null
                                ? Align(
                                  alignment: Alignment.centerRight,
                                  child: suffix!,
                                )
                                : const SizedBox(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (bottom != null) bottom!,
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(200);
}
