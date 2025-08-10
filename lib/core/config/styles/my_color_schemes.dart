part of './themes.dart';

class MyColorScheme {
  static const ColorScheme lightScheme = ColorScheme(
    scrim: Color.fromRGBO(22, 25, 56, 0.5),
    tertiary: Color(0xFF797979),
    onTertiary: Color(0xFF161938),
    primaryContainer: Color.fromRGBO(33, 182, 255, 1),
    onPrimaryContainer: Color.fromRGBO(255, 255, 255, 1),
    brightness: Brightness.light,
    //background: Color.fromRGBO(255, 255, 255, 1),
    //onBackground: Color.fromRGBO(158, 158, 158, 1),
    //primary: Color.fromRGBO(17, 130, 246, 1),
    primary: Color.fromRGBO(33, 182, 255, 1),
    onPrimary: Color.fromRGBO(255, 255, 255, 1),
    //secondary: Color.fromARGB(255, 202, 202, 202),
    secondary: Color.fromRGBO(241, 154, 23, 1),
    onSecondary: Color.fromRGBO(255, 255, 255, 1),
    error: Color.fromRGBO(192, 58, 43, 1),
    onError: Color.fromRGBO(244, 67, 54, 0.5),
    surface: Color.fromRGBO(243, 243, 243, 1),
    onSurface: Color.fromRGBO(255, 255, 255, 1),
    //surfaceVariant: Color.fromRGBO(36, 43, 46, 1),
    onSurfaceVariant: Colors.transparent,

    tertiaryContainer: Colors.transparent,
    onTertiaryContainer: Colors.transparent,
    errorContainer: Colors.transparent,
    onErrorContainer: Colors.transparent,
    outline: Colors.transparent,
    outlineVariant: Colors.transparent,
    shadow: Colors.transparent,
    inverseSurface: Colors.transparent,
    onInverseSurface: Colors.transparent,
    inversePrimary: Colors.transparent,
    surfaceTint: Colors.transparent,
  );
}
