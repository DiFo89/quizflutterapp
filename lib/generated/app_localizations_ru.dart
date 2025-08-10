// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get error => 'Ошибка';

  @override
  String get routeNotFound => 'Путь не найден';

  @override
  String get backTo => 'Вернуться назад';

  @override
  String get loginScreenTitle => 'Вход';

  @override
  String get scoreScreenTitle => 'Рекорды';

  @override
  String get quizScreenTitle => 'Игра';

  @override
  String get menuScreenTitle => 'Главное меню';

  @override
  String get loginDialogPasswordHint => 'Пароль';

  @override
  String get loginDialogLoginHint => 'Логин';

  @override
  String get loginDialogDescription => 'Введите пароль для входа в профиль.';

  @override
  String get registerDialogDescription => 'Введите имя профиля и пароль для создания.';

  @override
  String get rulesTitle => 'Правила';

  @override
  String get rulesDescription => 'В игре требуется отвечать на вопросы. В каждом вопросе представлены описание вопроса и несколько ответов, среди которых только один является верным. Игра допускает совершение двух ошибок, однако на третью следует завершение игры и занесение результатов в таблицу лидеров. За каждый отвеченный вопрос начисляется опыт. От сложности вопроса зависит и вознаграждение.';

  @override
  String get addProfile => 'Новый профиль';

  @override
  String get logInButton => 'Войти';

  @override
  String get addProdileButton => 'Создать профиль';

  @override
  String get incorrectPassword => 'Неверный пароль';

  @override
  String get existingLoginName => 'Такой логин уже существует';

  @override
  String get selectProfileTitle => 'Выберите профиль:';

  @override
  String get logoutButton => 'Выйти';

  @override
  String get logoutDialogDescription => 'Вы уверены, что хотите выйти из профиля?';

  @override
  String get startGameButton => 'Начать игру';

  @override
  String get leadersButton => 'Лидеры';

  @override
  String get quizExitWarning => 'Если вы выйдете, то игра прервется и результаты будут занесены в таблицу лидеров. Вы уверены?';

  @override
  String get quizExitWarningButton => 'Выйти';

  @override
  String get quizLossDescription => 'Вы исчерпали попытки.';

  @override
  String quizLossResult(int count) {
    return 'Ваш счет: $count';
  }

  @override
  String quizMissCountTitle(int count) {
    return 'Осталось попыток: $count';
  }

  @override
  String get quizQuestionEnd => 'You are a great guy! All questions are over, you are invincible...';
}
