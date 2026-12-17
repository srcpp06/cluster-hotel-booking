import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Figma'dagi oq, ingichka chegarali va yengil soyali kartochka.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double? radius;
  final bool shadow;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.color,
    this.borderColor,
    this.radius,
    this.shadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius ?? 16.r);
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: color ?? context.appColors.greyscale0,
        shape: RoundedRectangleBorder(
          borderRadius: r,
          side: BorderSide(color: borderColor ?? context.appColors.greyscale30),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding ?? EdgeInsets.all(16.r),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Kulrang fonli ikon qutichasi (ro'yxat elementlarining chap tomonida).
class IconBox extends StatelessWidget {
  final IconData icon;
  final double? size;
  final Color? background;
  final Color? iconColor;

  const IconBox({
    super.key,
    required this.icon,
    this.size,
    this.background,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final s = size ?? 40.r;
    return Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        color: background ?? context.appColors.greyscale15,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(
        icon,
        size: s * .5,
        color: iconColor ?? context.appColors.greyscale75,
      ),
    );
  }
}
