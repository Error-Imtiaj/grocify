
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive typography for Grocify.
/// Font family names must match pubspec.yaml registrations.
abstract final class AppTextStyle {
  static const displayFamily = 'Space Grotesk';
  static const bodyFamily = 'DM Sans';

  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: displayFamily,
      fontSize: 48.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -2.5.sp,
      height: 1.04,
    ),
    headlineMedium: TextStyle(
      fontFamily: displayFamily,
      fontSize: 32.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -1.5.sp,
      height: 1.1,
    ),
    headlineSmall: TextStyle(
      fontFamily: displayFamily,
      fontSize: 24.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.9.sp,
      height: 1.2,
    ),
    titleLarge: TextStyle(
      fontFamily: displayFamily,
      fontSize: 20.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5.sp,
      height: 1.2,
    ),
    titleMedium: TextStyle(
      fontFamily: displayFamily,
      fontSize: 18.sp,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      height: 1.45,
    ),
    bodyMedium: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      height: 1.4,
    ),
    labelLarge: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 14.sp,
      fontWeight: FontWeight.w700,
      height: 1.25,
    ),
    labelMedium: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 14.sp,
      fontWeight: FontWeight.w600,
      height: 1.25,
    ),
    labelSmall: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 12.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.7.sp,
      height: 1.25,
    ),
  );
}
