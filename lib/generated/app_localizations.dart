import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru')
  ];

  /// No description provided for @error.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get error;

  /// No description provided for @routeNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Путь не найден'**
  String get routeNotFound;

  /// No description provided for @backTo.
  ///
  /// In ru, this message translates to:
  /// **'Вернуться назад'**
  String get backTo;

  /// No description provided for @loginScreenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вход'**
  String get loginScreenTitle;

  /// No description provided for @scoreScreenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Рекорды'**
  String get scoreScreenTitle;

  /// No description provided for @quizScreenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Игра'**
  String get quizScreenTitle;

  /// No description provided for @menuScreenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Главное меню'**
  String get menuScreenTitle;

  /// No description provided for @loginDialogPasswordHint.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get loginDialogPasswordHint;

  /// No description provided for @loginDialogLoginHint.
  ///
  /// In ru, this message translates to:
  /// **'Логин'**
  String get loginDialogLoginHint;

  /// No description provided for @loginDialogDescription.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль для входа в профиль.'**
  String get loginDialogDescription;

  /// No description provided for @registerDialogDescription.
  ///
  /// In ru, this message translates to:
  /// **'Введите имя профиля и пароль для создания.'**
  String get registerDialogDescription;

  /// No description provided for @rulesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Правила'**
  String get rulesTitle;

  /// No description provided for @rulesDescription.
  ///
  /// In ru, this message translates to:
  /// **'В игре требуется отвечать на вопросы. В каждом вопросе представлены описание вопроса и несколько ответов, среди которых только один является верным. Игра допускает совершение двух ошибок, однако на третью следует завершение игры и занесение результатов в таблицу лидеров. За каждый отвеченный вопрос начисляется опыт. От сложности вопроса зависит и вознаграждение.'**
  String get rulesDescription;

  /// No description provided for @addProfile.
  ///
  /// In ru, this message translates to:
  /// **'Новый профиль'**
  String get addProfile;

  /// No description provided for @logInButton.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get logInButton;

  /// No description provided for @addProdileButton.
  ///
  /// In ru, this message translates to:
  /// **'Создать профиль'**
  String get addProdileButton;

  /// No description provided for @incorrectPassword.
  ///
  /// In ru, this message translates to:
  /// **'Неверный пароль'**
  String get incorrectPassword;

  /// No description provided for @existingLoginName.
  ///
  /// In ru, this message translates to:
  /// **'Такой логин уже существует'**
  String get existingLoginName;

  /// No description provided for @selectProfileTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите профиль:'**
  String get selectProfileTitle;

  /// No description provided for @logoutButton.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logoutButton;

  /// No description provided for @logoutDialogDescription.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите выйти из профиля?'**
  String get logoutDialogDescription;

  /// No description provided for @startGameButton.
  ///
  /// In ru, this message translates to:
  /// **'Начать игру'**
  String get startGameButton;

  /// No description provided for @leadersButton.
  ///
  /// In ru, this message translates to:
  /// **'Лидеры'**
  String get leadersButton;

  /// No description provided for @quizExitWarning.
  ///
  /// In ru, this message translates to:
  /// **'Если вы выйдете, то игра прервется и результаты будут занесены в таблицу лидеров. Вы уверены?'**
  String get quizExitWarning;

  /// No description provided for @quizExitWarningButton.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get quizExitWarningButton;

  /// No description provided for @quizLossDescription.
  ///
  /// In ru, this message translates to:
  /// **'Вы исчерпали попытки.'**
  String get quizLossDescription;

  /// No description provided for @quizLossResult.
  ///
  /// In ru, this message translates to:
  /// **'Ваш счет: {count}'**
  String quizLossResult(int count);

  /// No description provided for @quizMissCountTitle.
  ///
  /// In ru, this message translates to:
  /// **'Осталось попыток: {count}'**
  String quizMissCountTitle(int count);

  /// No description provided for @quizQuestionEnd.
  ///
  /// In ru, this message translates to:
  /// **'You are a great guy! All questions are over, you are invincible...'**
  String get quizQuestionEnd;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ru': return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
