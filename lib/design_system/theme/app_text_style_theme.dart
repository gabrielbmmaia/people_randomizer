import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextTheme extends ThemeExtension<AppTextTheme> {
  final TextStyle s28;
  final TextStyle s22;
  final TextStyle s20;
  final TextStyle s18;
  final TextStyle s16;
  final TextStyle s14;
  final TextStyle s12;

  const AppTextTheme({
    required this.s28,
    required this.s22,
    required this.s20,
    required this.s18,
    required this.s16,
    required this.s14,
    required this.s12,
  });

  static AppTextTheme defaultStyles(Color defaultColor) {
    const fontFamily = 'Inter';
    return AppTextTheme(
      s28: TextStyle(
        fontSize: 28.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        color: defaultColor,
        height: 1.2,
      ),
      s22: TextStyle(
        fontSize: 28.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        color: defaultColor,
      ),
      s20: TextStyle(
        fontSize: 20.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        height: 1.3,
        color: defaultColor,
      ),
      s18: TextStyle(
        fontSize: 20.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        height: 1.5.h,
        color: defaultColor,
      ),
      s16: TextStyle(
        fontSize: 16.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        color: defaultColor,
        height: 1.5,
      ),
      s14: TextStyle(
        fontSize: 14.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        color: defaultColor,
        height: 1.4,
      ),
      s12: TextStyle(
        fontSize: 12.sp,
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.w400,
        color: defaultColor,
        height: 1.3,
      ),
    );
  }

  @override
  AppTextTheme copyWith({
    TextStyle? h1,
    TextStyle? h2,
    TextStyle? h3,
    TextStyle? h4,
    TextStyle? h5,
    TextStyle? h6,
    TextStyle? h7,
    TextStyle? h8,
    TextStyle? h9,
    TextStyle? h10,
  }) {
    return AppTextTheme(
      s28: h1 ?? s28,
      s22: h2 ?? s22,
      s20: h3 ?? s20,
      s18: h4 ?? s18,
      s16: h5 ?? s16,
      s14: h6 ?? s14,
      s12: h7 ?? s12,
    );
  }

  @override
  AppTextTheme lerp(covariant ThemeExtension<AppTextTheme>? other, double t) {
    if (other is! AppTextTheme) {
      return this;
    }
    return AppTextTheme(
      s28: TextStyle.lerp(s28, other.s28, t)!,
      s22: TextStyle.lerp(s22, other.s22, t)!,
      s20: TextStyle.lerp(s20, other.s20, t)!,
      s18: TextStyle.lerp(s18, other.s18, t)!,
      s16: TextStyle.lerp(s16, other.s16, t)!,
      s14: TextStyle.lerp(s14, other.s14, t)!,
      s12: TextStyle.lerp(s12, other.s12, t)!,
    );
  }
}

extension TextStyleExtension on TextStyle {
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
}
