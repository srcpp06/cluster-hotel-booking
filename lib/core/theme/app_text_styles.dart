import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

/// Typography tokens from the Figma "Style Guide → Typography" page.
/// All styles default to Greyscale/100; override colour with `copyWith`.
abstract final class AppTextStyles {
  static const fontFamily = 'Poppins';

  static TextStyle _s(double size, FontWeight weight, {double? lineHeight}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size.sp,
    fontWeight: weight,
    // Figma "normal" line height for Poppins is 1.5× the font size.
    height: lineHeight == null ? 1.5 : lineHeight / size,
    color: AppColors.greyscale100,
    // Material 3 body styles add 0.25 tracking; Figma uses none.
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Poppins SemiBold 40
  static TextStyle get headline1 => _s(40, FontWeight.w600);

  /// Poppins Medium 32
  static TextStyle get headline2 => _s(32, FontWeight.w500);

  /// Poppins SemiBold 24 / 28
  static TextStyle get headline3 => _s(24, FontWeight.w600, lineHeight: 28);

  /// Poppins Medium 20
  static TextStyle get headline4 => _s(20, FontWeight.w500);

  /// Poppins SemiBold 16
  static TextStyle get title1 => _s(16, FontWeight.w600);

  /// Poppins SemiBold 14
  static TextStyle get title2 => _s(14, FontWeight.w600);

  /// Poppins Medium 14
  static TextStyle get title2Medium => _s(14, FontWeight.w500);

  /// Poppins Regular 16
  static TextStyle get body => _s(16, FontWeight.w400);

  /// Poppins Regular 14
  static TextStyle get paragraph1 => _s(14, FontWeight.w400);

  /// Poppins Regular 12
  static TextStyle get paragraph2 => _s(12, FontWeight.w400);

  /// Poppins Medium 12
  static TextStyle get paragraph2Medium => _s(12, FontWeight.w500);

  /// 12/700 label used by compact outline buttons ("View more", "View on Map").
  static TextStyle get label => _s(12, FontWeight.w700);

  /// Poppins Medium 10
  static TextStyle get helper1 => _s(10, FontWeight.w500);

  /// Poppins SemiBold 8
  static TextStyle get helper2 => _s(8, FontWeight.w600);
}
