part of 'themes.dart';

class ThemeColors extends ThemeExtension<ThemeColors> {
  final Color background;
  final Color appBarBackground;
  final Color systemBottomBar;
  final Color statusBarBackground;

  final Color mainBackground;
  final Color mainCardBackground;
  final Color mainCardIcon;
  final Color mainButtonBackground;
  final Color mainButtonIcon;
  final Color appBarIcon;
  final Color dialogBackground;
  final Color dialogBorder;
  final Color dialogBackFill;
  final Color loader;
  final Color errorBackgorund;
  final Color errorIcon;
  final Color textFieldBackground;
  final Color textFieldActiveBorder;
  final Color textFieldErrorBorder;
  final Color textFieldCursor;
  final Color primaryButtonBackground;
  final Color primaryButtonOverlay;
  final Color lvlBackground;
  final Color lvlBarSelectedBackground;
  final Color lvlBarUnselectedBackground;
  final Color questionPanelBackground;
  final Color questionIcon;
  final Color quizAnswerBackground;
  final Color quizAnswerSelectedBorder;
  final Color quizAnswerFalseBackground;
  final Color quizAnswerTrueBackground;
  final Color quizAnswerHover;
  final Color quizNextButtonActiveBackground;
  final Color quizNextButtonInactiveBackground;
  final Color quizNextButtonIcon;

  ThemeColors({
    required this.background,
    required this.appBarBackground,
    required this.systemBottomBar,
    required this.statusBarBackground,
    required this.mainBackground,
    required this.mainCardBackground,
    required this.mainCardIcon,
    required this.mainButtonBackground,
    required this.mainButtonIcon,
    required this.appBarIcon,
    required this.dialogBackground,
    required this.dialogBorder,
    required this.dialogBackFill,
    required this.loader,
    required this.errorBackgorund,
    required this.errorIcon,
    required this.textFieldBackground,
    required this.textFieldActiveBorder,
    required this.textFieldErrorBorder,
    required this.textFieldCursor,
    required this.primaryButtonBackground,
    required this.primaryButtonOverlay,
    required this.lvlBackground,
    required this.lvlBarSelectedBackground,
    required this.lvlBarUnselectedBackground,
    required this.questionPanelBackground,
    required this.questionIcon,
    required this.quizAnswerBackground,
    required this.quizAnswerSelectedBorder,
    required this.quizAnswerFalseBackground,
    required this.quizAnswerTrueBackground,
    required this.quizAnswerHover,
    required this.quizNextButtonActiveBackground,
    required this.quizNextButtonInactiveBackground,
    required this.quizNextButtonIcon,
  });

  @override
  ThemeExtension<ThemeColors> copyWith({
    Color? newBackground,
    Color? newAppBarBackground,
    Color? newSystemBottomBar,
    Color? newStatusBarBackground,
    Color? newMainBackground,
    Color? newMainCardBackground,
    Color? newMainCardIcon,
    Color? newMainButtonBackground,
    Color? newMainButtonIcon,
    Color? newAppBarIcon,
    Color? newDialogBackground,
    Color? newDialogBorder,
    Color? newDialogBackFill,
    Color? newLoader,
    Color? newErrorBackgorund,
    Color? newErrorIcon,
    Color? newTextFieldBackground,
    Color? newTextFieldActiveBorder,
    Color? newTextFieldErrorBorder,
    Color? newTextFieldCursor,
    Color? newPrimaryButtonBackground,
    Color? newPrimaryButtonOverlay,
    Color? newLvlBackground,
    Color? newLvlBarSelectedBackground,
    Color? newLvlBarUnselectedBackground,
    Color? newQuestionPanelBackground,
    Color? newQuestionIcon,
    Color? newQuizAnswerBackground,
    Color? newQuizAnswerSelectedBorder,
    Color? newQuizAnswerFalseBackground,
    Color? newQuizAnswerTrueBackground,
    Color? newQuizAnswerHover,
    Color? newQuizNextButtonInactiveBackground,
    Color? newQuizNextButtonIcon,
    Color? newQuizNextButtonActiveBackground,
  }) {
    return ThemeColors(
      background: newBackground ?? background,
      appBarBackground: newAppBarBackground ?? appBarBackground,
      statusBarBackground: newStatusBarBackground ?? statusBarBackground,
      systemBottomBar: newSystemBottomBar ?? systemBottomBar,
      dialogBackFill: newDialogBackFill ?? dialogBackFill,
      dialogBackground: newDialogBackground ?? dialogBackground,
      dialogBorder: newDialogBorder ?? dialogBorder,
      loader: newLoader ?? loader,
      errorBackgorund: newErrorBackgorund ?? errorBackgorund,
      errorIcon: newErrorIcon ?? errorIcon,
      appBarIcon: newAppBarIcon ?? appBarIcon,
      mainBackground: newMainBackground ?? mainBackground,
      mainButtonBackground: newMainButtonBackground ?? mainButtonBackground,
      mainButtonIcon: newMainButtonIcon ?? mainButtonIcon,
      mainCardBackground: newMainCardBackground ?? mainCardBackground,
      mainCardIcon: newMainCardIcon ?? mainCardIcon,
      textFieldActiveBorder: newTextFieldActiveBorder ?? textFieldActiveBorder,
      textFieldBackground: newTextFieldBackground ?? textFieldBackground,
      textFieldCursor: newTextFieldCursor ?? textFieldCursor,
      textFieldErrorBorder: newTextFieldErrorBorder ?? textFieldErrorBorder,
      primaryButtonBackground:
          newPrimaryButtonBackground ?? primaryButtonBackground,
      primaryButtonOverlay: newPrimaryButtonOverlay ?? primaryButtonOverlay,
      lvlBackground: newLvlBackground ?? lvlBackground,
      lvlBarSelectedBackground:
          newLvlBarSelectedBackground ?? lvlBarSelectedBackground,
      lvlBarUnselectedBackground:
          newLvlBarUnselectedBackground ?? lvlBarUnselectedBackground,
      questionIcon: newQuestionIcon ?? questionIcon,
      questionPanelBackground:
          newQuestionPanelBackground ?? questionPanelBackground,
      quizAnswerBackground: newQuizAnswerBackground ?? quizAnswerBackground,
      quizAnswerFalseBackground:
          newQuizAnswerFalseBackground ?? quizAnswerFalseBackground,
      quizAnswerSelectedBorder:
          newQuizAnswerSelectedBorder ?? quizAnswerSelectedBorder,
      quizAnswerTrueBackground:
          newQuizAnswerTrueBackground ?? quizAnswerTrueBackground,
      quizAnswerHover: newQuizAnswerHover ?? quizAnswerHover,
      quizNextButtonIcon: newQuizNextButtonIcon ?? quizNextButtonIcon,
      quizNextButtonActiveBackground:
          newQuizNextButtonActiveBackground ?? quizNextButtonActiveBackground,
      quizNextButtonInactiveBackground:
          newQuizNextButtonInactiveBackground ??
          quizNextButtonInactiveBackground,
    );
  }

  @override
  ThemeExtension<ThemeColors> lerp(
    ThemeExtension<ThemeColors>? other,
    double t,
  ) {
    if (other is! ThemeColors) {
      return this;
    }

    return ThemeColors(
      background: Color.lerp(background, other.background, t)!,
      appBarBackground:
          Color.lerp(appBarBackground, other.appBarBackground, t)!,
      statusBarBackground:
          Color.lerp(statusBarBackground, other.statusBarBackground, t)!,
      systemBottomBar: Color.lerp(systemBottomBar, other.systemBottomBar, t)!,
      loader: Color.lerp(loader, other.loader, t)!,
      errorBackgorund: Color.lerp(errorBackgorund, other.errorBackgorund, t)!,
      errorIcon: Color.lerp(errorIcon, other.errorIcon, t)!,
      appBarIcon: Color.lerp(appBarIcon, other.appBarIcon, t)!,
      mainBackground: Color.lerp(mainBackground, other.mainBackground, t)!,
      mainButtonBackground:
          Color.lerp(mainButtonBackground, other.mainButtonBackground, t)!,
      mainButtonIcon: Color.lerp(mainButtonIcon, other.mainButtonIcon, t)!,
      mainCardBackground:
          Color.lerp(mainCardBackground, other.mainCardBackground, t)!,
      mainCardIcon: Color.lerp(mainCardIcon, other.mainCardIcon, t)!,
      dialogBackFill: Color.lerp(dialogBackFill, other.dialogBackFill, t)!,
      dialogBackground:
          Color.lerp(dialogBackground, other.dialogBackground, t)!,
      dialogBorder: Color.lerp(dialogBorder, other.dialogBorder, t)!,
      textFieldActiveBorder:
          Color.lerp(textFieldActiveBorder, other.textFieldActiveBorder, t)!,
      textFieldBackground:
          Color.lerp(textFieldBackground, other.textFieldBackground, t)!,
      textFieldCursor: Color.lerp(textFieldCursor, other.textFieldCursor, t)!,
      textFieldErrorBorder:
          Color.lerp(textFieldErrorBorder, other.textFieldErrorBorder, t)!,
      primaryButtonBackground:
          Color.lerp(
            primaryButtonBackground,
            other.primaryButtonBackground,
            t,
          )!,
      primaryButtonOverlay:
          Color.lerp(primaryButtonOverlay, other.primaryButtonOverlay, t)!,
      lvlBackground: Color.lerp(lvlBackground, other.lvlBackground, t)!,
      lvlBarSelectedBackground:
          Color.lerp(
            lvlBarSelectedBackground,
            other.lvlBarSelectedBackground,
            t,
          )!,
      lvlBarUnselectedBackground:
          Color.lerp(
            lvlBarUnselectedBackground,
            other.lvlBarUnselectedBackground,
            t,
          )!,
      questionIcon: Color.lerp(questionIcon, other.questionIcon, t)!,
      questionPanelBackground:
          Color.lerp(
            questionPanelBackground,
            other.questionPanelBackground,
            t,
          )!,
      quizAnswerBackground:
          Color.lerp(quizAnswerBackground, other.quizAnswerBackground, t)!,
      quizAnswerFalseBackground:
          Color.lerp(
            quizAnswerFalseBackground,
            other.quizAnswerFalseBackground,
            t,
          )!,
      quizAnswerSelectedBorder:
          Color.lerp(
            quizAnswerSelectedBorder,
            other.quizAnswerSelectedBorder,
            t,
          )!,
      quizAnswerTrueBackground:
          Color.lerp(
            quizAnswerTrueBackground,
            other.quizAnswerTrueBackground,
            t,
          )!,
      quizAnswerHover: Color.lerp(quizAnswerHover, other.quizAnswerHover, t)!,
      quizNextButtonActiveBackground:
          Color.lerp(
            quizNextButtonActiveBackground,
            other.quizNextButtonActiveBackground,
            t,
          )!,
      quizNextButtonIcon:
          Color.lerp(quizNextButtonIcon, other.quizNextButtonIcon, t)!,
      quizNextButtonInactiveBackground:
          Color.lerp(
            quizNextButtonInactiveBackground,
            other.quizNextButtonInactiveBackground,
            t,
          )!,
    );
  }

  static ThemeColors get defaultColors => ThemeColors(
    background: Colors.indigo,
    appBarBackground: const Color.fromARGB(255, 122, 132, 190),
    statusBarBackground: Colors.white,
    systemBottomBar: Colors.black,
    appBarIcon: Colors.white,
    errorBackgorund: const Color.fromARGB(123, 255, 93, 82),
    errorIcon: Colors.red,
    dialogBackFill: Colors.black26,
    dialogBackground: const Color.fromARGB(255, 247, 247, 247),
    dialogBorder: const Color.fromARGB(255, 68, 22, 8),
    mainBackground: Colors.indigo,
    mainCardIcon: Colors.white,
    mainButtonBackground: const Color.fromARGB(143, 255, 255, 255),
    mainButtonIcon: Colors.white,
    mainCardBackground: const Color.fromARGB(143, 255, 255, 255),
    loader: Colors.white,
    textFieldActiveBorder: Colors.indigo,
    textFieldBackground: Colors.white,
    textFieldCursor: Colors.black,
    textFieldErrorBorder: Colors.red,
    primaryButtonBackground: Colors.indigo,
    primaryButtonOverlay: Colors.white,
    lvlBackground: const Color.fromARGB(255, 189, 161, 7),
    lvlBarSelectedBackground: const Color.fromARGB(255, 189, 161, 7),
    lvlBarUnselectedBackground: Colors.white,
    questionIcon: const Color.fromARGB(255, 189, 161, 7),
    questionPanelBackground: const Color.fromARGB(255, 122, 132, 190),
    quizAnswerBackground: const Color.fromARGB(255, 122, 132, 190),
    quizAnswerHover: const Color.fromRGBO(255, 255, 255, 0.158),
    quizAnswerFalseBackground: const Color.fromARGB(127, 244, 67, 54),
    quizAnswerSelectedBorder: const Color.fromARGB(255, 189, 161, 7),
    quizAnswerTrueBackground: const Color.fromARGB(125, 76, 175, 79),
    quizNextButtonActiveBackground: const Color.fromARGB(255, 189, 161, 7),
    quizNextButtonIcon: Colors.white,
    quizNextButtonInactiveBackground: Colors.grey,
  );
}
