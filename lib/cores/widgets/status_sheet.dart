import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/blur_bottom_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Muvaffaqiyat haqida xabar beruvchi sheet (masalan "New password successfully created").
Future<void> showSuccessSheet(
  BuildContext context, {
  required String title,
  required String message,
  required String buttonText,
  VoidCallback? onPressed,
}) {
  return showBlurBottomSheet(
    context: context,
    builder: (ctx) => _StatusBody(
      icon: Icons.check_rounded,
      title: title,
      message: message,
      actions: [
        Expanded(
          child: AppButton(
            text: buttonText,
            onPressed: () {
              Navigator.pop(ctx);
              onPressed?.call();
            },
          ),
        ),
      ],
    ),
  );
}

/// Ha/Yo'q tasdiqlash sheet'i (masalan "Log Out — Are you sure?").
/// true qaytsa tasdiqlangan.
Future<bool> showConfirmSheet(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmText,
  String cancelText = 'Cancel',
  bool danger = false,
}) async {
  final result = await showBlurBottomSheet<bool>(
    context: context,
    builder: (ctx) => _StatusBody(
      icon: Icons.question_mark_rounded,
      iconColor: danger ? ctx.appColors.error90 : null,
      title: title,
      message: message,
      divider: true,
      actions: [
        Expanded(
          child: AppButton.outline(
            text: cancelText,
            onPressed: () => Navigator.pop(ctx, false),
          ),
        ),
        Gap(8.w),
        Expanded(
          child: AppButton(
            text: confirmText,
            type: danger ? AppButtonType.danger : AppButtonType.primary,
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ),
      ],
    ),
  );
  return result ?? false;
}

class _StatusBody extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final String message;
  final List<Widget> actions;
  final bool divider;

  const _StatusBody({
    required this.icon,
    this.iconColor,
    required this.title,
    required this.message,
    required this.actions,
    this.divider = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(24.h),
        Container(
          width: 32.r,
          height: 32.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: iconColor ?? context.appColors.primary65,
          ),
          child: Icon(icon, size: 20.r, color: context.appColors.greyscale0),
        ),
        Gap(16.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.textStyles.title1.copyWith(
            color: context.appColors.greyscale200,
          ),
        ),
        Gap(4.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: context.textStyles.paragraph1.copyWith(
              color: context.appColors.greyscale75,
            ),
          ),
        ),
        Gap(24.h),
        if (divider) Divider(height: 1, color: context.appColors.greyscale30),
        Padding(
          padding: EdgeInsets.all(12.r),
          child: Row(children: actions),
        ),
      ],
    );
  }
}

void showAppSnack(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: error
            ? context.appColors.error90
            : context.appColors.greyscale100,
        content: Text(message),
      ),
    );
}
