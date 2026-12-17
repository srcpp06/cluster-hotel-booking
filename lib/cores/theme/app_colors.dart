import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show BuildContext, Color, Theme;

class AppColors {
  // Greyscale colors
  final Color greyscale0;
  final Color greyscale05;
  final Color greyscale15;
  final Color greyscale30;
  final Color greyscale50;
  final Color greyscale75;
  final Color greyscale100;
  final Color greyscale200;
  final Color greyscale400;

  // Primary colors
  final Color primary0;
  final Color primary10;
  final Color primary50;
  final Color primary65;
  final Color primary90;
  final Color primary100;
  final Color primary200;

  // Alert/Error colors
  final Color error0;
  final Color error10;
  final Color error25;
  final Color error50;
  final Color error65;
  final Color error90;
  final Color error100;

  // Alert/Warning colors
  final Color warning0;
  final Color warning10;
  final Color warning25;
  final Color warning50;
  final Color warning65;
  final Color warning90;
  final Color warning100;

  // Accent (price, availability)
  final Color accent;

  const AppColors({
    required this.greyscale0,
    required this.greyscale05,
    required this.greyscale15,
    required this.greyscale30,
    required this.greyscale50,
    required this.greyscale75,
    required this.greyscale100,
    required this.greyscale200,
    required this.greyscale400,

    required this.primary0,
    required this.primary10,
    required this.primary50,
    required this.primary65,
    required this.primary90,
    required this.primary100,
    required this.primary200,

    required this.error0,
    required this.error10,
    required this.error25,
    required this.error50,
    required this.error65,
    required this.error90,
    required this.error100,

    required this.warning0,
    required this.warning10,
    required this.warning25,
    required this.warning50,
    required this.warning65,
    required this.warning90,
    required this.warning100,
    required this.accent,
  });

  static const light = AppColors(
    greyscale0: Color(0xFFFFFFFF),
    greyscale05: Color(0xFFFAFAFA),
    greyscale15: Color(0xFFF4F4F4),
    greyscale30: Color(0xFFEEEEEE),
    greyscale50: Color(0xFFDDDDDD),
    greyscale75: Color(0xFF8D8D8D),
    greyscale100: Color(0xFF404040),
    greyscale200: Color(0xFF000000),
    greyscale400: Color(0xFFB3BBD1),

    primary0: Color(0xFFE2FFF2),
    primary10: Color(0xFFB4F0D6),
    primary50: Color(0xFF98C9B4),
    primary65: Color(0xFF83AF9C),
    primary90: Color(0xFF6F9585),
    primary100: Color(0xFF506C60),
    primary200: Color(0xFF3A4D45),

    error0: Color(0xFFFCF6F6),
    error10: Color(0xFFFAEDED),
    error25: Color(0xFFEBB8B8),
    error50: Color(0xFFE09595),
    error65: Color(0xFFD67272),
    error90: Color(0xFFCC4F4F),
    error100: Color(0xFF9A2D2D),

    warning0: Color(0xFFFEFBF4),
    warning10: Color(0xFFFDF8E9),
    warning25: Color(0xFFF9E2A8),
    warning50: Color(0xFFF6D47D),
    warning65: Color(0xFFF3C551),
    warning90: Color(0xFFF0B726),
    warning100: Color(0xFFBA890D),
    accent: Color(0xFFCC725D),
  );

  static const dark = AppColors(
    greyscale0: Color(0xFF121212),
    greyscale05: Color(0xFF1A1A1A),
    greyscale15: Color(0xFF242424),
    greyscale30: Color(0xFF2E2E2E),
    greyscale50: Color(0xFF454545),
    greyscale75: Color(0xFF8D8D8D),
    greyscale100: Color(0xFFBFBFBF),
    greyscale200: Color(0xFFFFFFFF),
    greyscale400: Color(0xFF4A5568),

    primary0: Color(0xFF12241C),
    primary10: Color(0xFF1B3528),
    primary50: Color(0xFF4D8068),
    primary65: Color(0xFF6FA088),
    primary90: Color(0xFF8FC0A8),
    primary100: Color(0xFFA8D4BE),
    primary200: Color(0xFFC4E5D5),

    error0: Color(0xFF2A1717),
    error10: Color(0xFF3D2020),
    error25: Color(0xFF6B3535),
    error50: Color(0xFF9A4A4A),
    error65: Color(0xFFC06464),
    error90: Color(0xFFE08888),
    error100: Color(0xFFF0B0B0),

    warning0: Color(0xFF2A2410),
    warning10: Color(0xFF3D3416),
    warning25: Color(0xFF6B5A20),
    warning50: Color(0xFF9A7E2A),
    warning65: Color(0xFFC4A03A),
    warning90: Color(0xFFE0B84A),
    warning100: Color(0xFFF0D080),
    accent: Color(0xFFE08870),
  );

  static AppColors of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.dark
        : AppColors.light;
  }
}
