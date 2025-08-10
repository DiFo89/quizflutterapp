part of 'themes.dart';

class ThemeTextStyles extends ThemeExtension<ThemeTextStyles> {
  final TextStyle routeErrorScreenLink;
  final TextStyle routeErrorScreen;
  final TextStyle baseError;
  final TextStyle appBarTitle;
  final TextStyle dialogTitle;
  final TextStyle dialogDescription;
  final TextStyle textField;
  final TextStyle textFieldHint;
  final TextStyle questionTitle;
  final TextStyle questionAnswerTitle;
  final TextStyle scoreTitle;
  final TextStyle scoreValue;
  final TextStyle userCardTitle;
  final TextStyle userAddButtonTitle;
  final TextStyle primaryButton;
  final TextStyle paleButton;
  final TextStyle loginSelectTitle;
  final TextStyle lvlTitle;
  final TextStyle scoreCardName;
  final TextStyle scoreCardDate;
  final TextStyle scoreCardNum;
  final TextStyle quizCategoryTitle;
  final TextStyle quizDifficultyTitle;
  final TextStyle quizMissCountTitle;

  ThemeTextStyles({
    required this.routeErrorScreenLink,
    required this.routeErrorScreen,
    required this.baseError,
    required this.appBarTitle,
    required this.dialogTitle,
    required this.dialogDescription,
    required this.textField,
    required this.textFieldHint,
    required this.questionTitle,
    required this.questionAnswerTitle,
    required this.scoreTitle,
    required this.scoreValue,
    required this.userCardTitle,
    required this.userAddButtonTitle,
    required this.paleButton,
    required this.primaryButton,
    required this.loginSelectTitle,
    required this.lvlTitle,
    required this.scoreCardDate,
    required this.scoreCardName,
    required this.scoreCardNum,
    required this.quizCategoryTitle,
    required this.quizDifficultyTitle,
    required this.quizMissCountTitle,
  });

  @override
  ThemeExtension<ThemeTextStyles> copyWith({
    TextStyle? newRouteErrorScreenLink,
    TextStyle? newBaseError,
    TextStyle? newRouteErrorScreen,
    TextStyle? newDialogTitle,
    TextStyle? newDialogDescription,
    TextStyle? newTextField,
    TextStyle? newTextFieldHint,
    TextStyle? newQuestionTitle,
    TextStyle? newQuestionAnswerTitle,
    TextStyle? newScoreTitle,
    TextStyle? newScoreValue,
    TextStyle? newUserCardTitle,
    TextStyle? newUserAddButtonTitle,
    TextStyle? newAppBarTitle,
    TextStyle? newPrimaryButton,
    TextStyle? newPaleButton,
    TextStyle? newLoginSelectTitle,
    TextStyle? newLvlTitle,
    TextStyle? newScoreCardName,
    TextStyle? newScoreCardDate,
    TextStyle? newScoreCardNum,
    TextStyle? newQuizCategoryTitle,
    TextStyle? newQuizDifficultyTitle,
    TextStyle? newQuizMissCountTitle,
  }) {
    return ThemeTextStyles(
      routeErrorScreenLink: newRouteErrorScreenLink ?? routeErrorScreenLink,

      baseError: newBaseError ?? baseError,
      routeErrorScreen: newRouteErrorScreen ?? routeErrorScreen,
      dialogDescription: newDialogDescription ?? dialogDescription,
      dialogTitle: newDialogTitle ?? dialogTitle,
      questionAnswerTitle: newQuestionAnswerTitle ?? questionAnswerTitle,
      questionTitle: newQuestionTitle ?? questionTitle,
      appBarTitle: newAppBarTitle ?? appBarTitle,
      scoreTitle: newScoreTitle ?? scoreTitle,
      scoreValue: newScoreValue ?? scoreValue,
      userAddButtonTitle: newUserAddButtonTitle ?? userAddButtonTitle,
      userCardTitle: newUserCardTitle ?? userCardTitle,
      textField: newTextField ?? textField,
      textFieldHint: newTextFieldHint ?? textFieldHint,
      paleButton: newPaleButton ?? paleButton,
      primaryButton: newPrimaryButton ?? primaryButton,
      loginSelectTitle: newLoginSelectTitle ?? loginSelectTitle,
      lvlTitle: newLvlTitle ?? lvlTitle,
      scoreCardDate: newScoreCardDate ?? scoreCardDate,
      scoreCardName: newScoreCardName ?? scoreCardName,
      scoreCardNum: newScoreCardNum ?? scoreCardNum,
      quizCategoryTitle: newQuizCategoryTitle ?? quizCategoryTitle,
      quizDifficultyTitle: newQuizDifficultyTitle ?? quizDifficultyTitle,
      quizMissCountTitle: newQuizMissCountTitle ?? quizMissCountTitle,
    );
  }

  @override
  ThemeExtension<ThemeTextStyles> lerp(
    covariant ThemeExtension<ThemeTextStyles>? other,
    double t,
  ) {
    if (other is! ThemeTextStyles) {
      return this;
    }

    return ThemeTextStyles(
      routeErrorScreenLink:
          TextStyle.lerp(routeErrorScreenLink, other.routeErrorScreenLink, t)!,

      baseError: TextStyle.lerp(baseError, other.baseError, t)!,
      routeErrorScreen:
          TextStyle.lerp(routeErrorScreen, other.routeErrorScreen, t)!,
      textField: TextStyle.lerp(textField, other.textField, t)!,
      textFieldHint: TextStyle.lerp(textFieldHint, other.textFieldHint, t)!,
      questionAnswerTitle:
          TextStyle.lerp(questionAnswerTitle, other.questionAnswerTitle, t)!,
      questionTitle: TextStyle.lerp(questionTitle, other.questionTitle, t)!,
      appBarTitle: TextStyle.lerp(appBarTitle, other.appBarTitle, t)!,
      userAddButtonTitle:
          TextStyle.lerp(userAddButtonTitle, other.userAddButtonTitle, t)!,
      userCardTitle: TextStyle.lerp(userCardTitle, other.userCardTitle, t)!,
      scoreTitle: TextStyle.lerp(scoreTitle, other.scoreTitle, t)!,
      scoreValue: TextStyle.lerp(scoreValue, other.scoreValue, t)!,
      dialogDescription:
          TextStyle.lerp(dialogDescription, other.dialogDescription, t)!,
      dialogTitle: TextStyle.lerp(dialogTitle, other.dialogTitle, t)!,
      paleButton: TextStyle.lerp(paleButton, other.paleButton, t)!,
      primaryButton: TextStyle.lerp(primaryButton, other.primaryButton, t)!,
      loginSelectTitle:
          TextStyle.lerp(loginSelectTitle, other.loginSelectTitle, t)!,
      lvlTitle: TextStyle.lerp(lvlTitle, other.lvlTitle, t)!,
      scoreCardDate: TextStyle.lerp(scoreCardDate, other.scoreCardDate, t)!,
      scoreCardName: TextStyle.lerp(scoreCardName, other.scoreCardName, t)!,
      scoreCardNum: TextStyle.lerp(scoreCardNum, other.scoreCardNum, t)!,
      quizCategoryTitle:
          TextStyle.lerp(quizCategoryTitle, other.quizCategoryTitle, t)!,
      quizDifficultyTitle:
          TextStyle.lerp(quizDifficultyTitle, other.quizDifficultyTitle, t)!,
      quizMissCountTitle:
          TextStyle.lerp(quizMissCountTitle, other.quizMissCountTitle, t)!,
    );
  }

  static ThemeTextStyles get defaultTextStyles => ThemeTextStyles(
    routeErrorScreenLink: errorScreenLinkTextStyle,
    baseError: baseErrorTextStyle,
    routeErrorScreen: errorScreenTextStyle,
    appBarTitle: appbarTextStyle,
    questionAnswerTitle: questionAnswerTitleTextStyle,
    questionTitle: questionTitleTextStyle,
    dialogDescription: dialogDescriptionTextStyle,
    dialogTitle: dialogTitleTextStyle,
    scoreTitle: scoreTitleTextStyle,
    scoreValue: scoreValueTextStyle,
    userAddButtonTitle: userAddButtonTitleTextStyle,
    userCardTitle: userCardTitleTextStyle,
    textField: textFieldTextStyle,
    textFieldHint: textFieldHintTextStyle,
    paleButton: paleButtonTextStyle,
    primaryButton: primaryButtonTextStyle,
    loginSelectTitle: loginSelectTitleTextStyle,
    lvlTitle: lvlTitleTextStyle,
    scoreCardDate: scoreCardDateTextStyle,
    scoreCardName: scoreCardNameTextStyle,
    scoreCardNum: scoreCardNumTextStyle,
    quizCategoryTitle: quizCategoryTitleTextStyle,
    quizDifficultyTitle: quizDifficultyTitleTextStyle,
    quizMissCountTitle: quizMissCountTitleTextStyle,
  );
}
