import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';

class AppPreferencesService extends GetxService {
  final GetStorage _storage = GetStorage();

  static const String _languageKey = 'appLanguage';
  static const String _themeKey = 'appTheme';

  // Default language: English
  Locale get savedLocale {
    final languageCode = _storage.read<String>(_languageKey) ?? 'en_US';

    if (languageCode == 'ar_YE') {
      return const Locale('ar', 'YE');
    }

    return const Locale('en', 'US');
  }

  // Default theme: Dark
  ThemeMode get savedThemeMode {
    final theme = _storage.read<String>(_themeKey) ?? 'dark';

    return theme == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  // Save selected language
  Future<void> changeLanguage(Locale locale) async {
    await _storage.write(
      _languageKey,
      '${locale.languageCode}_${locale.countryCode}',
    );

    Get.updateLocale(locale);
  }

  // Save selected theme
  Future<void> changeTheme(ThemeMode mode) async {
    final theme = mode == ThemeMode.light ? 'light' : 'dark';

    await _storage.write(_themeKey, theme);

    Get.changeThemeMode(mode);
  }
}
