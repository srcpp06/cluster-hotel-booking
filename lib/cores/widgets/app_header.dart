import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:svg_flutter/svg_flutter.dart';

/// Ichki sahifalarning yuqorisidagi oq kartochka ko'rinishidagi sarlavha:
/// [<]  Title
///      subtitle                       [actions]
class AppHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final VoidCallback? onBack;
  final bool showBack;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.onBack,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: context.appColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.appColors.greyscale15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (showBack)
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: onBack ?? () => Navigator.maybePop(context),
              icon: Icon(
                Icons.chevron_left_rounded,
                size: 24.r,
                color: context.appColors.greyscale100,
              ),
            ),
          Gap(4.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.title1.copyWith(
                    color: context.appColors.greyscale100,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.helper1.copyWith(
                      fontWeight: FontWeight.w400,
                      color: context.appColors.greyscale75,
                    ),
                  ),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}

/// Logo + "Cluster" yozuvi (auth sahifalari tepasi).
class BrandHeader extends StatelessWidget {
  final VoidCallback? onClose;

  const BrandHeader({super.key, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppLogo(),
        const Spacer(),
        if (onClose != null) AppIconButton(icon: Icons.close, onTap: onClose),
      ],
    );
  }
}

class AppLogo extends StatelessWidget {
  final double? size;
  final TextStyle? style;

  const AppLogo({super.key, this.size, this.style});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/logo/app_logo.svg',
          width: size ?? 32.r,
          height: size ?? 32.r,
        ),
        Gap(6.w),
        Text(
          'Cluster',
          style:
              style ??
              context.textStyles.headline4.copyWith(
                color: context.appColors.greyscale100,
              ),
        ),
      ],
    );
  }
}
