import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'app_colors_theme.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Inter',
    colorScheme: ColorScheme.light(
      primary: AppColorsTheme.light.primary,
      secondary: AppColorsTheme.light.secondary,
      surface: AppColorsTheme.light.surface,
      error: AppColorsTheme.light.error,
      onPrimary: AppColorsTheme.light.text,
      onSecondary: AppColorsTheme.light.text,
      onSurface: AppColorsTheme.light.text,
      onError: AppColorsTheme.light.text,
    ),
    scaffoldBackgroundColor: AppColorsTheme.light.background,
    extensions: [
      AppColorsTheme.light,
      AppTextTheme.defaultStyles(AppColorsTheme.light.text),
    ],
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColorsTheme.light.surface,
      foregroundColor: AppColorsTheme.light.text,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
  );

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'Inter',
    colorScheme: ColorScheme.dark(
      primary: AppColorsTheme.dark.primary,
      secondary: AppColorsTheme.dark.secondary,
      surface: AppColorsTheme.dark.surface,
      error: AppColorsTheme.dark.error,
      onPrimary: AppColorsTheme.dark.text,
      onSecondary: AppColorsTheme.dark.text,
      onSurface: AppColorsTheme.dark.text,
      onError: AppColorsTheme.dark.text,
    ),
    scaffoldBackgroundColor: AppColorsTheme.dark.background,
    extensions: [
      AppColorsTheme.dark,
      AppTextTheme.defaultStyles(AppColorsTheme.dark.text),
    ],
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColorsTheme.dark.surface,
      foregroundColor: AppColorsTheme.dark.text,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
  );
}

extension AppThemeAccess on BuildContext {
  AppColorsTheme get appColors => Theme.of(this).extension<AppColorsTheme>()!;

  AppTextTheme get appText => Theme.of(this).extension<AppTextTheme>()!;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
