import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';

class AppLocaleController extends ChangeNotifier {
  static const _languageCodeKey = 'selected_language_code';

  Locale? _locale;

  Locale? get locale => _locale;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageCodeKey);
    if (languageCode == null) return;

    final supportedLocale = _supportedLocaleFor(languageCode);
    if (supportedLocale == null) return;

    _locale = supportedLocale;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    final supportedLocale = _supportedLocaleFor(locale.languageCode);
    if (supportedLocale == null || supportedLocale == _locale) return;

    _locale = supportedLocale;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageCodeKey, supportedLocale.languageCode);
  }

  Locale? _supportedLocaleFor(String languageCode) {
    for (final locale in AppLocalizations.supportedLocales) {
      if (locale.languageCode == languageCode) {
        return locale;
      }
    }
    return null;
  }
}
