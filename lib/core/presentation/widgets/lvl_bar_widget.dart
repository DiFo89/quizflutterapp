import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';

class LvlBarWidget extends StatefulWidget {
  final double progress;
  const LvlBarWidget({super.key, required this.progress});

  @override
  State<LvlBarWidget> createState() => _LvlBarWidgetState();
}

class _LvlBarWidgetState extends State<LvlBarWidget>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: widget.progress,
    );

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.lvlBackground,
          ),
          child: Center(
            child: Consumer(
              builder: (context, ref, child) {
                return Text(
                  ref
                      .watch(SelectedUserStateNotifier.currentLevelProvider)
                      .toString(),
                  style: context.textStyles.lvlTitle,
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            width: double.infinity,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: context.colors.lvlBarUnselectedBackground,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Consumer(
                builder: (context, ref, child) {
                  ref.listen(
                    SelectedUserStateNotifier.currentLvlPregressProvider,
                    (prev, next) {
                      _controller.animateTo(next, curve: Curves.easeOut);
                    },
                  );
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          return Container(
                            width: constraints.maxWidth * _controller.value,
                            decoration: BoxDecoration(
                              color: context.colors.lvlBarSelectedBackground,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
