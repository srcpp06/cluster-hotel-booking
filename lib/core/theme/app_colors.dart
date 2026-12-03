import 'package:flutter/material.dart';

/// Colour tokens taken 1:1 from the Figma "Style Guide → Color" page.
abstract final class AppColors {
  // Greyscale
  static const greyscale0 = Color(0xFFFFFFFF);
  static const greyscale5 = Color(0xFFFAFAFA);
  static const greyscale15 = Color(0xFFF4F4F4);
  static const greyscale30 = Color(0xFFEEEEEE);
  static const greyscale50 = Color(0xFFDDDDDD);
  static const greyscale75 = Color(0xFF8D8D8D);
  static const greyscale100 = Color(0xFF404040);
  static const greyscale150 = Color(0xFF212121);
  static const greyscale200 = Color(0xFF000000);
  static const greyscale300 = Color(0xFFAAAAAA);
  static const greyscale400 = Color(0xFFB3BBD1);

  // Primary
  static const primary0 = Color(0xFFE2FFF2);
  static const primary15 = Color(0xFFB4F0D6);
  static const primary30 = Color(0xFF98C9B4);
  static const primary50 = Color(0xFF83AF9C);
  static const primary75 = Color(0xFF6F9585);
  static const primary90 = Color(0xFF506C60);
  static const primary100 = Color(0xFF3A4D45);

  // Alert / Success surface (used by inline info alerts)
  static const success0 = Color(0xFFF5FBF5);

  // Alert / Error
  static const error0 = Color(0xFFFCF6F6);
  static const error10 = Color(0xFFFAEDED);
  static const error25 = Color(0xFFEBB8B8);
  static const error50 = Color(0xFFE09595);
  static const error65 = Color(0xFFD67272);
  static const error90 = Color(0xFFCC4F4F);
  static const error100 = Color(0xFF9A2D2D);

  // Alert / Warning
  static const warning0 = Color(0xFFFEFBF4);
  static const warning10 = Color(0xFFFDF8E9);
  static const warning25 = Color(0xFFF9E2A8);
  static const warning50 = Color(0xFFF6D47D);
  static const warning65 = Color(0xFFF3C551);
  static const warning90 = Color(0xFFF0B726);
  static const warning100 = Color(0xFFBA890D);

  /// Dimmed backdrop used behind bottom sheets / dialogs.
  // Accent ("only N rooms left", map pins, Sundays, sold out)
  static const accent = Color(0xFFC45E45);
  static const accentLight = Color(0xFFFFF0EC);
  static const accentPale = Color(0xFFFFC6B8);
  static const star = Color(0xFFF0B726);
  static const badge = Color(0xFFFF0000);
  static const shimmerBase = Color(0xFFE5E8F1);
  static const shimmerHighlight = Color(0xFFF8F9FD);
  static const skeletonCover = Color(0xFFE7EAF2);

  static const info = Color(0xFF4285F4);
  static const warningToast = Color(0xFFFFB700);

  static const barrier = Color(0x66000000);
}
