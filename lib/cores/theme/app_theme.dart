import 'package:cluster_hotel_booking_app/cores/theme/app_colors.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData light = ThemeData(
    brightness: Brightness.light,
    fontFamily: AppTextStyles.fontName,
    scaffoldBackgroundColor: AppColors.light.greyscale0,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.light.primary90,
      primary: AppColors.light.primary90,
      surface: AppColors.light.greyscale0,
    ),
    extensions: [AppTextStyles.appTextStyles],
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.light.greyscale100),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(327.w, 48.h),
        shadowColor: Colors.transparent,
        backgroundColor: AppColors.light.primary90,
        disabledBackgroundColor: AppColors.light.greyscale50,
        disabledForegroundColor: AppColors.light.greyscale75,
        elevation: 0,
        foregroundColor: AppColors.light.greyscale0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.light.primary90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.light.greyscale30),
        borderRadius: BorderRadius.circular(10.r),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.error90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.error90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      errorStyle: AppTextStyles.appTextStyles.paragraph2.copyWith(
        color: AppColors.light.error90,
      ),
      filled: true,
      fillColor: AppColors.light.greyscale05,
      hintStyle: AppTextStyles.appTextStyles.paragraph1.copyWith(
        color: AppColors.light.greyscale75,
      ),
    ),
  );

  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    fontFamily: AppTextStyles.fontName,
    extensions: [AppTextStyles.appTextStyles],
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.dark.greyscale100),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(327.w, 48.h),
        backgroundColor: AppColors.dark.primary65,
        elevation: 0,
        foregroundColor: AppColors.dark.greyscale0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      focusColor: AppColors.light.primary90,
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.primary90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.greyscale30),
        borderRadius: BorderRadius.circular(10.r),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.error90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark.error90),
        borderRadius: BorderRadius.circular(10.r),
      ),
      errorStyle: AppTextStyles.appTextStyles.paragraph2.copyWith(
        color: AppColors.light.error90,
      ),
      filled: true,
      fillColor: AppColors.dark.greyscale05,
      hintStyle: AppTextStyles.appTextStyles.paragraph1.copyWith(
        color: AppColors.dark.greyscale75,
      ),
    ),
  );
}

extension BuildContextAdd on BuildContext {
  AppTextStyles get textStyles => Theme.of(this).extension<AppTextStyles>()!;
  AppColors get appColors => AppColors.of(this);
}
