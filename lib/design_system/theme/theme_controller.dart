import 'package:flutter/material.dart';

import '../../core/helpers/preferences_helper.dart';

class ThemeController extends ChangeNotifier {
  final PreferencesHelper preferencesHelper;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  ThemeController({
    required this.preferencesHelper,
    required ThemeMode initialTheme,
  }) : _themeMode = initialTheme;

  Future<void> toggleTheme({required ThemeMode themeMode}) async {
    _themeMode = themeMode;
    notifyListeners();
    await preferencesHelper.setThemeMode(themeMode);
  }
}
