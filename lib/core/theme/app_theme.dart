
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/core/theme/app_text_style.dart';

/// Responsive Material 3 theme for Grocify.
abstract final class AppTheme {
  static final ThemeData light = _build(AppColors.lightScheme);
  static final ThemeData dark = _build(AppColors.darkScheme);

  static ThemeData _build(ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;

    final focus = isDark ? AppColors.lime : AppColors.accentInk;

    final border = BorderSide(
      color: scheme.outline,
      width: 2.w,
    );

    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.r),
    );

    OutlineInputBorder fieldBorder(Color color, double width) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          color: color,
          width: width.w,
        ),
      );
    }

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,

      scaffoldBackgroundColor: scheme.surfaceContainerLow,

      fontFamily: AppTextStyle.bodyFamily,

      textTheme: AppTextStyle.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),

      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,

      focusColor: focus.withAlpha(55),

      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1.h,
      ),

      // App bar
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        titleTextStyle: AppTextStyle.textTheme.headlineSmall?.copyWith(
          color: scheme.onSurface,
        ),
        shape: Border(
          bottom: border,
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
          side: border,
        ),
      ),

      // Filled buttons
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: Size(48.w, 48.h),
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 10.h,
          ),
          textStyle: AppTextStyle.textTheme.labelLarge,
          shape: controlShape,
          side: border,
        ).copyWith(
          side: WidgetStateProperty.resolveWith(
            (states) {
              if (states.contains(WidgetState.disabled)) {
                return BorderSide.none;
              }

              if (states.contains(WidgetState.focused)) {
                return BorderSide(
                  color: AppColors.onLime,
                  width: 3.w,
                );
              }

              return border;
            },
          ),
        ),
      ),

      // Outlined buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: Size(48.w, 48.h),
          textStyle: AppTextStyle.textTheme.labelLarge,
          shape: controlShape,
        ).copyWith(
          side: WidgetStateProperty.resolveWith(
            (states) {
              if (states.contains(WidgetState.disabled)) {
                return BorderSide(
                  color: scheme.outlineVariant,
                );
              }

              if (states.contains(WidgetState.focused)) {
                return BorderSide(
                  color: focus,
                  width: 3.w,
                );
              }

              return border;
            },
          ),
        ),
      ),

      // Text fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,

        floatingLabelStyle: TextStyle(
          color: focus,
        ),

        hintStyle: TextStyle(
          color: scheme.onSurfaceVariant,
        ),

        contentPadding: EdgeInsets.symmetric(
          horizontal: 14.w,
          vertical: 14.h,
        ),

        border: fieldBorder(scheme.outline, 2),
        enabledBorder: fieldBorder(scheme.outline, 2),
        focusedBorder: fieldBorder(focus, 3),
        errorBorder: fieldBorder(scheme.error, 2),
        focusedErrorBorder: fieldBorder(scheme.error, 3),
      ),

      // Navigation bar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        height: 68.h,
        elevation: 0,
        indicatorColor: scheme.primary,
        indicatorShape: controlShape,

        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24.sp,
            color: states.contains(WidgetState.selected)
                ? scheme.onPrimary
                : scheme.onSurfaceVariant,
          ),
        ),

        labelTextStyle: WidgetStatePropertyAll(
          AppTextStyle.textTheme.labelMedium?.copyWith(
            color: scheme.onSurface,
          ),
        ),
      ),

      // Progress indicators
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.progress,
        linearTrackColor: isDark
            ? AppColors.darkTrack
            : AppColors.track,
        linearMinHeight: 8.h,
      ),

      // Bottom sheets
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        modalBackgroundColor: scheme.surface,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24.r),
          ),
          side: border,
        ),
      ),
    );
  }
}
