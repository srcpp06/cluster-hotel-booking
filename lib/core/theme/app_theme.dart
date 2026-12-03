import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        fontFamily: AppTextStyles.fontFamily,
        scaffoldBackgroundColor: AppColors.greyscale0,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary75,
          primary: AppColors.primary75,
          surface: AppColors.greyscale0,
          error: AppColors.error90,
        ),
        splashFactory: InkSparkle.splashFactory,
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColors.primary75,
          selectionHandleColor: AppColors.primary75,
        ),
        appBarTheme: const AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          backgroundColor: AppColors.greyscale0,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      );
}
