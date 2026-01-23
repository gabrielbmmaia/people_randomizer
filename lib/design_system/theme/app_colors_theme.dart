import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppColorsTheme extends ThemeExtension<AppColorsTheme> {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color text;
  final Color textVariant;
  final Color divider;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color success;
  final Color error;

  const AppColorsTheme({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.text,
    required this.textVariant,
    required this.divider,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.success,
    required this.error,
  });

  static const AppColorsTheme light = AppColorsTheme(
    primary: AppColors.lPrimary,
    secondary: AppColors.lSecondary,
    background: AppColors.lBackground,
    surface: AppColors.lSurface,
    text: AppColors.lText,
    textVariant: AppColors.lTextVariant,
    divider: AppColors.lDivider,
    shimmerBase: AppColors.lShimmerBase,
    shimmerHighlight: AppColors.lShimmerHighlight,
    success: AppColors.success,
    error: AppColors.error,
  );

  static const AppColorsTheme dark = AppColorsTheme(
    primary: AppColors.dPrimary,
    secondary: AppColors.dSecondary,
    background: AppColors.dBackground,
    surface: AppColors.dSurface,
    text: AppColors.dText,
    textVariant: AppColors.dTextVariant,
    divider: AppColors.dDivider,
    shimmerBase: AppColors.dShimmerBase,
    shimmerHighlight: AppColors.dShimmerHighlight,
    success: AppColors.success,
    error: AppColors.error,
  );

  @override
  ThemeExtension<AppColorsTheme> copyWith({
    Color? primary,
    Color? secondary,
    Color? background,
    Color? surface,
    Color? text,
    Color? textVariant,
    Color? divider,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? success,
    Color? error,
  }) {
    return AppColorsTheme(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      text: text ?? this.text,
      textVariant: textVariant ?? this.textVariant,
      divider: divider ?? this.divider,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  ThemeExtension<AppColorsTheme> lerp(
    covariant ThemeExtension<AppColorsTheme>? other,
    double t,
  ) {
    if (other is! AppColorsTheme) {
      return this;
    }
    return AppColorsTheme(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      text: Color.lerp(text, other.text, t)!,
      textVariant: Color.lerp(textVariant, other.textVariant, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(
        shimmerHighlight,
        other.shimmerHighlight,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}
