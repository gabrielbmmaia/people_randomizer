import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:people_randomizer/core/helpers/preferences_helper.dart';
import 'package:people_randomizer/design_system/theme/theme_controller.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

final injector = GetIt.instance;

class CoreDI {
  const CoreDI._();

  static Future<void> inject() async {
    injector.registerLazySingleton<PreferencesHelper>(
      () => PreferencesHelperImpl(),
    );
    await _themeInitialization();
    injector.registerLazySingleton<Talker>(() => TalkerFlutter.init());

    injector.registerLazySingleton<Dio>(() {
      final options = BaseOptions(
        baseUrl: 'https://randomuser.me/api',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      final dio = Dio(options);
      dio.interceptors.add(
        TalkerDioLogger(
          talker: injector<Talker>(),
          settings: const TalkerDioLoggerSettings(
            printRequestData: true,
            printResponseData: true,
            printRequestHeaders: false,
          ),
        ),
      );

      return dio;
    });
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
