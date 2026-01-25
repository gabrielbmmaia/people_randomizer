import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:people_randomizer/core/helpers/network_info.dart';
import 'package:people_randomizer/core/helpers/preferences_helper.dart';
import 'package:people_randomizer/design_system/theme/theme_controller.dart';
import 'package:people_randomizer/features/person/data/models/person/person_model.dart';
import 'package:people_randomizer/features/person/person_di.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

final sl = GetIt.instance;

class CoreDI {
  const CoreDI._();

  static void _loadFeaturesDependencies() {
    PersonDI.inject();
  }

  static Future<void> inject() async {
    sl.registerLazySingleton<Talker>(() => TalkerFlutter.init());
    sl.registerLazySingleton<PreferencesHelper>(() => PreferencesHelperImpl());
    sl.registerLazySingleton<InternetConnection>(() => InternetConnection());
    sl.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(connectionChecker: sl()),
    );
    _networkInitialization();
    await _isarInitialization();
    await _themeInitialization();
    _loadFeaturesDependencies();
  }

  static void _networkInitialization() {
    sl.registerLazySingleton<Dio>(() {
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
          talker: sl<Talker>(),
          settings: const TalkerDioLoggerSettings(
            printRequestData: false,
            printResponseData: false,
            printRequestHeaders: false,
            printResponseHeaders: false,
            printResponseMessage: true,
          ),
        ),
      );
      return dio;
    });
  }

  static Future<void> _isarInitialization() async {
    final dir = await getApplicationDocumentsDirectory();
    final isar = await Isar.open(
      [PersonModelSchema],
      directory: dir.path,
      name: 'people_randomizer',
    );
    sl.registerLazySingleton<Isar>(() => isar);
  }

  static Future<void> _themeInitialization() async {
    final prefs = sl<PreferencesHelper>();
    final savedTheme = await prefs.getThemeMode();
    sl.registerLazySingleton(
      () => ThemeController(preferencesHelper: sl(), initialTheme: savedTheme),
    );
  }
}
