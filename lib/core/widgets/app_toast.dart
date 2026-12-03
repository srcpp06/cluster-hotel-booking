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
  const AppToastView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.info,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            const AppIcon(AppIcons.check, size: 20, color: AppColors.greyscale0),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(message, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale0)),
            ),
          ],
        ),
      ),
    );
  }
}
