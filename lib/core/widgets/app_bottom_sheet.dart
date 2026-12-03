import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_button.dart';
import '../constants/app_icons.dart';
import 'app_icon.dart';

/// Shows a floating rounded sheet over a blurred, dimmed backdrop,
/// matching the modal style used throughout the kit.
///
/// With [plain] the [builder] gets the bare rounded card (no handle/padding)
/// and the sheet floats with 24px margins — the "Filter & Sort" / "Booking" style.
Future<T?> showAppBottomSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool isDismissible = true,
  bool plain = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    builder: (ctx) => Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: isDismissible ? () => Navigator.of(ctx).pop() : null,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: const ColoredBox(color: AppColors.barrier),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: plain
                ? EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.w + MediaQuery.viewInsetsOf(ctx).bottom)
                : EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w + MediaQuery.viewInsetsOf(ctx).bottom),
            child: plain
                ? Material(
                    color: AppColors.greyscale0,
                    borderRadius: BorderRadius.circular(16.r),
                    clipBehavior: Clip.antiAlias,
                    child: builder(ctx),
                  )
                : AppSheetSurface(child: builder(ctx)),
          ),
        ),
      ],
    ),
  );
}

/// White rounded container with the grab handle at the top.
class AppSheetSurface extends StatelessWidget {
  const AppSheetSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.greyscale0,
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 16.w, 24.w, 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 60.w,
                height: 4.w,
                decoration: BoxDecoration(color: AppColors.greyscale30, borderRadius: BorderRadius.circular(100.r)),
              ),
            ),
            SizedBox(height: 16.w),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}

/// "Congratulation!" style success content with a check badge and an action.
class SuccessSheetContent extends StatelessWidget {
  const SuccessSheetContent({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8.w),
          Container(
            width: 28.r,
            height: 28.r,
            decoration: const BoxDecoration(color: AppColors.primary50, shape: BoxShape.circle),
            child: AppIcon(AppIcons.check, size: 18, color: AppColors.greyscale0),
          ),
          SizedBox(height: 23.w),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.title1),
          SizedBox(height: 6.w),
          Text(message, textAlign: TextAlign.center, style: AppTextStyles.paragraph1),
          SizedBox(height: 21.w),
          AppButton(label: actionLabel, onPressed: onAction),
        ],
      ),
    );
  }
}
