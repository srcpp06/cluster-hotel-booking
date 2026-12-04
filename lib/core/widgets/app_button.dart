import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';

enum AppButtonVariant { primary, secondary }

enum AppButtonSize {
  /// 52 px — Title 1 label (onboarding, "Sign Up" secondary).
  large,

  /// 48 px — Title 2 label (form actions).
  medium,

  /// 40 px — Title 2 label (inline "Edit").
  small,
}

/// The "Button" component from the Figma kit.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.expand = true,
    this.leading,
    this.isLoading = false,
    this.labelStyle,
  });

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = AppButtonSize.medium,
    this.expand = true,
    this.leading,
    this.isLoading = false,
    this.labelStyle,
  }) : variant = AppButtonVariant.secondary;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool expand;
  final Widget? leading;
  final bool isLoading;

  /// Overrides the size-derived label style (colour still follows the state).
  final TextStyle? labelStyle;

  double get _height => switch (size) {
    AppButtonSize.large => 52,
    AppButtonSize.medium => 48,
    AppButtonSize.small => 40,
  };

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final isPrimary = variant == AppButtonVariant.primary;

    final Color bg;
    final Color fg;
    TextStyle style;
    if (!enabled && isPrimary) {
      bg = AppColors.greyscale50;
      fg = AppColors.greyscale75;
      // Disabled buttons in the kit use Title 1 regardless of size.
      style = size == AppButtonSize.small ? AppTextStyles.title2 : AppTextStyles.title1;
    } else {
      bg = isPrimary ? AppColors.primary75 : AppColors.greyscale0;
      fg = isPrimary ? AppColors.greyscale0 : AppColors.greyscale100;
      style = size == AppButtonSize.large ? AppTextStyles.title1 : AppTextStyles.title2;
    }

    style = labelStyle ?? style;
    final radius = BorderRadius.circular(12.r);
    final child = Container(
      height: _height.w,
      width: expand ? double.infinity : null,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: isPrimary ? null : Border.all(color: AppColors.greyscale30),
        boxShadow: isPrimary ? null : AppShadows.xSmall,
      ),
      alignment: expand ? Alignment.center : null,
      child: isLoading
          ? SizedBox.square(
              dimension: 20.r,
              child: CircularProgressIndicator(strokeWidth: 2, color: fg),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leading != null) ...[leading!, SizedBox(width: 8.w)],
                // Shrinks instead of overflowing on narrow screens / large text.
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: style.copyWith(color: fg),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
    );

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(borderRadius: radius, onTap: enabled ? onPressed : null, child: child),
    );
  }
}
