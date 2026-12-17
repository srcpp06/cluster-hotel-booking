import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppButtonType { primary, outline, dark, danger }

/// Loyihadagi barcha katta tugmalar uchun yagona komponent.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;
  final double? width;
  final double? height;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.width,
    this.height,
    this.icon,
  });

  const AppButton.outline({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.width,
    this.height,
    this.icon,
  }) : type = AppButtonType.outline;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final (Color bg, Color fg, BorderSide side) = switch (type) {
      AppButtonType.primary => (
        colors.primary90,
        colors.greyscale0,
        BorderSide.none,
      ),
      AppButtonType.outline => (
        colors.greyscale0,
        colors.greyscale100,
        BorderSide(color: colors.greyscale30),
      ),
      AppButtonType.dark => (
        colors.greyscale100,
        colors.greyscale0,
        BorderSide.none,
      ),
      AppButtonType.danger => (
        colors.error90,
        colors.greyscale0,
        BorderSide.none,
      ),
    };
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      child: ElevatedButton(
        onPressed: isLoading ? () {} : onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: Size.zero,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          elevation: 0,
          shadowColor: Colors.transparent,
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: colors.greyscale50,
          disabledForegroundColor: colors.greyscale75,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: onPressed == null ? BorderSide.none : side,
          ),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 20.r,
                child: CircularProgressIndicator(strokeWidth: 2, color: fg),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[icon!, SizedBox(width: 8.w)],
                  Flexible(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.title2,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// 40x40 kvadrat ikon tugma (yopish, filtr, yurakcha va h.k.)
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;
  final double? size;
  final bool bordered;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.color,
    this.size,
    this.bordered = true,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.appColors.greyscale0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: bordered
            ? BorderSide(color: context.appColors.greyscale30)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: SizedBox.square(
          dimension: size ?? 40.r,
          child: Icon(
            icon,
            size: 20.r,
            color: color ?? context.appColors.greyscale100,
          ),
        ),
      ),
    );
  }
}
