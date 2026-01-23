import 'package:get_it/get_it.dart';
import 'package:people_randomizer/core/helpers/preferences_helper.dart';
import 'package:people_randomizer/design_system/theme/theme_controller.dart';

final injector = GetIt.instance;

class CoreDI {
  const CoreDI._();

  static Future<void> inject() async {
    injector.registerLazySingleton<PreferencesHelper>(
      () => PreferencesHelperImpl(),
    );
    await _themeInitialization();
  }

  static Future<void> _themeInitialization() async {
    final prefs = injector<PreferencesHelper>();
    final savedTheme = await prefs.getThemeMode();
    injector.registerLazySingleton(
      () => ThemeController(
        preferencesHelper: injector(),
        initialTheme: savedTheme,
      ),
    );
  }
}
