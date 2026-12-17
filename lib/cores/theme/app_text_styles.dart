import 'package:flutter/material.dart';

class AppTextStyles extends ThemeExtension<AppTextStyles> {
  final TextStyle headline1;
  final TextStyle headline2;
  final TextStyle headline3;
  final TextStyle headline4;
  final TextStyle title1;
  final TextStyle title2;
  final TextStyle paragraph1;
  final TextStyle paragraph2;
  final TextStyle helper1;
  final TextStyle helper2;

  const AppTextStyles({
    required this.headline1,
    required this.headline2,
    required this.headline3,
    required this.headline4,
    required this.title1,
    required this.title2,
    required this.paragraph1,
    required this.paragraph2,
    required this.helper1,
    required this.helper2,
  });
  static const fontName = 'Poppins';

  static const AppTextStyles appTextStyles = AppTextStyles(
    headline1: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 40,
    ),
    headline2: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w500,
      fontSize: 32,
    ),
    headline3: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 24,
    ),
    headline4: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w500,
      fontSize: 20,
    ),
    title1: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    title2: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    paragraph1: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w400,
      fontSize: 14,
    ),
    paragraph2: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w400,
      fontSize: 12,
    ),
    helper1: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 10,
    ),
    helper2: TextStyle(
      fontFamily: fontName,
      fontWeight: FontWeight.w600,
      fontSize: 8,
    ),
  );
  @override
  ThemeExtension<AppTextStyles> copyWith({
    TextStyle? headline1,
    TextStyle? headline2,
    TextStyle? headline3,
    TextStyle? headline4,
    TextStyle? title1,
    TextStyle? title2,
    TextStyle? paragraph1,
    TextStyle? paragraph2,
    TextStyle? helper1,
    TextStyle? helper2,
  }) {
    return AppTextStyles(
      headline1: headline1 ?? this.headline1,
      headline2: headline2 ?? this.headline2,
      headline3: headline3 ?? this.headline3,
      headline4: headline4 ?? this.headline4,
      title1: title1 ?? this.title1,
      title2: title2 ?? this.title2,
      paragraph1: paragraph1 ?? this.paragraph1,
      paragraph2: paragraph2 ?? this.paragraph2,
      helper1: helper1 ?? this.helper1,
      helper2: helper2 ?? this.helper2,
    );
  }

  @override
  ThemeExtension<AppTextStyles> lerp(
    covariant ThemeExtension<AppTextStyles>? other,
    double t,
  ) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      headline1: TextStyle.lerp(headline1, other.headline1, t)!,
      headline2: TextStyle.lerp(headline2, other.headline2, t)!,
      headline3: TextStyle.lerp(headline3, other.headline3, t)!,
      headline4: TextStyle.lerp(headline4, other.headline4, t)!,
      title1: TextStyle.lerp(title1, other.title1, t)!,
      title2: TextStyle.lerp(title2, other.title2, t)!,
      paragraph1: TextStyle.lerp(paragraph1, other.paragraph1, t)!,
      paragraph2: TextStyle.lerp(paragraph2, other.paragraph2, t)!,
      helper1: TextStyle.lerp(helper1, other.helper1, t)!,
      helper2: TextStyle.lerp(helper2, other.helper2, t)!,
    );
  }
}
