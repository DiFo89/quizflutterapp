import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/language_model.dart';

class LanguageState extends StateNotifier<LanguageModel?> {
  final SharedPreferences prefs;
  LanguageState({LanguageModel? languageModel, required this.prefs})
    : super(languageModel);

  Future<void> getPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final language = prefs.getString('current_language');
    if (language == null || language == 'null') {
      return;
    }
    state = LanguageModel.fromJson(json.decode(language));
  }

  Future<void> setPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    LanguageModel? data = state;
    prefs.setString('current_language', json.encode(data?.toJson ?? "null"));
  }

  void changeLanguage(LanguageModel model) {
    state = model;
    setPreferences();
  }

  static StateNotifierProvider<LanguageState, LanguageModel?>
  languageStateProvider = StateNotifierProvider<LanguageState, LanguageModel?>((
    ref,
  ) {
    return LanguageState(prefs: GetIt.I<SharedPreferences>());
  });
}
