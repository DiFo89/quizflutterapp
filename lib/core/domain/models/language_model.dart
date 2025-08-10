import 'package:flutter/material.dart';

class LanguageModel {
  final String name;
  final Locale locale;

  LanguageModel({required this.name, required this.locale});

  @override
  bool operator ==(Object other) =>
      other is LanguageModel &&
      other.name == name &&
      other.locale.languageCode == locale.languageCode &&
      other.locale.countryCode == locale.countryCode;

  @override
  int get hashCode => Object.hash(name, locale);

  LanguageModel.fromJson(Map<String, dynamic> data)
      : name = data['name'],
        locale = Locale(data['language_code'], data['country_code']);

  Map<String, dynamic> get toJson => {
        "name": name,
        "language_code": locale.languageCode,
        "country_code": locale.countryCode,
      };
}
