import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../../../generated/app_localizations.dart';
import '../../domain/models/language_model.dart';

class ProjectLocales {
  static List<LanguageModel> languages = [
    LanguageModel(name: 'English', locale: const Locale('en', 'US')),
    LanguageModel(name: 'Русский', locale: const Locale('ru', 'RU')),
    LanguageModel(name: '中文', locale: const Locale('zh', 'CN')),
    LanguageModel(name: '中文', locale: const Locale('zh', 'HK')),
  ];

  static LanguageModel defaultLanguage = LanguageModel(
    name: 'Русский',
    locale: const Locale('ru', 'RU'),
  );

  static List<Locale> get supportedLocales =>
      languages.map((e) => e.locale).toList();

  static const localizationDelegates = <LocalizationsDelegate>[
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    DefaultCupertinoLocalizations.delegate,
    DefaultMaterialLocalizations.delegate,
    DefaultWidgetsLocalizations.delegate,
    AppLocalizations.delegate,
  ];

  static AppLocalizations of(BuildContext context) =>
      AppLocalizations.of(context);
}
