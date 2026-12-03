import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Shadow tokens from the Figma "Style Guide → Shadow" page (light mode).
abstract final class AppShadows {
  static const _ink = Color(0xFF1C202B);

  static final xSmall = [
    BoxShadow(color: _ink.withValues(alpha: .06), offset: const Offset(0, 1), blurRadius: 2),
  ];
  static final small = [
    BoxShadow(color: _ink.withValues(alpha: .05), offset: const Offset(0, 1), blurRadius: 3),
  ];
  static final medium = [
    BoxShadow(color: _ink.withValues(alpha: .06), offset: const Offset(0, 6), blurRadius: 10, spreadRadius: -2),
  ];
  static final large = [
    BoxShadow(color: _ink.withValues(alpha: .08), offset: const Offset(0, 12), blurRadius: 16, spreadRadius: -4),
  ];
  static final xLarge = [
    BoxShadow(color: _ink.withValues(alpha: .12), offset: const Offset(0, 24), blurRadius: 48, spreadRadius: -12),
  ];

  /// "Highlight/Input/Error" — red glow around an invalid input.
  static const inputError = [
    BoxShadow(color: AppColors.error50, blurRadius: 5),
  ];
}
