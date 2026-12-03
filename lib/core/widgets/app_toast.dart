import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

/// Blue "Toast" from the kit (e.g. "Sanur Resort added to wishlist"),
/// dropped over the top bar for a couple of seconds.
abstract final class AppToast {
  static OverlayEntry? _current;
  static Timer? _timer;

  static void show(BuildContext context, String message, {Duration duration = const Duration(seconds: 2)}) {
    hide();
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (ctx) => Positioned(
        top: MediaQuery.paddingOf(ctx).top + 16.w,
        left: 24.w,
        right: 24.w,
        child: AppToastView(message: message),
      ),
    );
    overlay.insert(entry);
    _current = entry;
    _timer = Timer(duration, hide);
  }

  static void hide() {
    _timer?.cancel();
    _current?.remove();
    _current = null;
  }
}

class AppToastView extends StatelessWidget {
  const AppToastView({super.key, required this.message})
    : color = AppColors.info,
      icon = AppIcons.check,
      foreground = AppColors.greyscale0;

  /// Yellow variant ("You must log in to continue").
  const AppToastView.warning({super.key, required this.message})
    : color = AppColors.warningToast,
      icon = AppIcons.warning,
      foreground = AppColors.greyscale100;

  final String message;
  final Color color;
  final String icon;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            AppIcon(icon, size: 20, color: foreground),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(message, style: AppTextStyles.paragraph2.copyWith(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}
