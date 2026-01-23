import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class PreferencesHelper {
  Future<void> setThemeMode(ThemeMode theme);

  Future<ThemeMode> getThemeMode();
}

class PreferencesHelperImpl implements PreferencesHelper {
  final _storage = FlutterSecureStorage(aOptions: AndroidOptions());
  final _kThemeMode = '_kThemeMode';

  @override
  Future<ThemeMode> getThemeMode() async {
    final theme = await _storage.read(key: _kThemeMode);
    return theme == null ? ThemeMode.system : ThemeMode.values.byName(theme);
  }

  @override
  Future<void> setThemeMode(ThemeMode theme) async {
    await _storage.write(key: _kThemeMode, value: theme.name);
  }
}
