import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'text_styles.dart';

part 'my_text_themes.dart';
part 'my_color_schemes.dart';
part './theme_text_styles.dart';
part './theme_colors.dart';
part './theme_gradients.dart';

class MyThemes {
  static ThemeData get lightTheme {
    ThemeColors colors = ThemeColors.defaultColors;
    return ThemeData(
      extensions: [
        colors,
        ThemeTextStyles.defaultTextStyles,
        ThemeGradients.standartGradients,
      ],
      fontFamily: 'Raleway',
      colorScheme: MyColorScheme.lightScheme,
      textTheme: MyTextThemes.standartTextTheme,
      scaffoldBackgroundColor: const Color.fromRGBO(243, 243, 243, 1),
      cardColor: const Color.fromRGBO(33, 182, 255, 1),
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarIconBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: colors.systemBottomBar,
          statusBarColor: colors.statusBarBackground,
        ),
        centerTitle: true,
        elevation: 0,
        color: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
        actionsIconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: appbarTextStyle,
      ),
    );
  }
}
