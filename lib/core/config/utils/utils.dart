import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

class Utils {
  static Locale? getDeviceLocale() {
    try {
      String data;
      if (kIsWeb) {
        return null;
      } else {
        data = Platform.localeName;
      }
      List<String> temp = data.split('_');
      return Locale(temp[0], temp[1]);
    } catch (error) {
      return null;
    }
  }

  static List<T> insertItems<T>(List<T> list, T item) {
    List<T> result = List.from(list);
    for (int i = 1; i < list.length * 2 - 1; i += 2) {
      result.insert(i, item);
    }
    return result;
  }

  static showCustomDialog(
    BuildContext context,
    Widget content, [
    VoidCallback? func,
  ]) {
    showDialog(
      barrierColor: context.colors.dialogBackFill,
      context: context,
      builder:
          (context) => Dialog(
            //surfaceTintColor: Colors.red,
            insetAnimationCurve: Curves.fastOutSlowIn,
            insetAnimationDuration: const Duration(milliseconds: 300),
            shadowColor: Colors.transparent,
            insetPadding: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height * 0.05,
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: context.colors.dialogBackground,
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(width: 2, color: context.colors.dialogBorder),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 365,
                minWidth: 200,
                maxHeight: 600,
              ),
              child: content,
            ),
          ),
    ).then((value) {
      if (func == null) {
        return;
      }
      func();
    });
  }

  static Widget getColorize({
    required BuildContext context,
    required Widget widget,
    Color? color,
  }) {
    color ??= Theme.of(context).colorScheme.primary;
    return ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: widget,
    );
  }
}
