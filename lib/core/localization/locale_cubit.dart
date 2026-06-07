import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._prefs) : super(const Locale('ar')) {
    _loadSavedLocale();
  }

  final SharedPreferences _prefs;
  static const String _localeKey = 'app_locale';

  void _loadSavedLocale() {
    final String? savedLang = _prefs.getString(_localeKey);
    if (savedLang != null && (savedLang == 'ar' || savedLang == 'en')) {
      emit(Locale(savedLang));
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    if (languageCode == 'ar' || languageCode == 'en') {
      await _prefs.setString(_localeKey, languageCode);
      emit(Locale(languageCode));
    }
  }
}
