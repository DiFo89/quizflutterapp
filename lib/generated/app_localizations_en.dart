// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get error => 'Error';

  @override
  String get routeNotFound => 'Route not found';

  @override
  String get backTo => 'Back to';

  @override
  String get loginScreenTitle => 'Login';

  @override
  String get scoreScreenTitle => 'Scores';

  @override
  String get quizScreenTitle => 'Quiz';

  @override
  String get menuScreenTitle => 'Main menu';

  @override
  String get loginDialogPasswordHint => 'Password';

  @override
  String get loginDialogLoginHint => 'Login';

  @override
  String get loginDialogDescription => 'Enter your password to log into your profile.';

  @override
  String get registerDialogDescription => 'Enter your profile name and password to create it.';

  @override
  String get rulesTitle => 'Rules';

  @override
  String get rulesDescription => 'The game requires answering questions. Each question contains a description of the question and several answers, of which only one is correct. The game allows two mistakes, but the third one ends the game and the results are entered into the leaderboard. For each answered question, experience is awarded. The reward depends on the complexity of the question.';

  @override
  String get addProfile => 'Add new profile';

  @override
  String get logInButton => 'Log in';

  @override
  String get addProdileButton => 'Create Profile';

  @override
  String get incorrectPassword => 'This password is incorrect';

  @override
  String get existingLoginName => 'This login has already exist';

  @override
  String get selectProfileTitle => 'Select profile:';

  @override
  String get logoutButton => 'Log out';

  @override
  String get logoutDialogDescription => 'Are you sure you want to log out?';

  @override
  String get startGameButton => 'Start game';

  @override
  String get leadersButton => 'Leaders';

  @override
  String get quizExitWarning => 'If you exit, the game will be interrupted and the results will be recorded on the leaderboard. Are you sure?';

  @override
  String get quizExitWarningButton => 'Exit';

  @override
  String get quizLossDescription => 'You have exhausted your attempts.';

  @override
  String quizLossResult(int count) {
    return 'Your account: $count';
  }

  @override
  String quizMissCountTitle(int count) {
    return 'Remaining attempts: $count';
  }

  @override
  String get quizQuestionEnd => 'Вы большой молодец! Все вопросы закончились, вы непобедимы...';
}
