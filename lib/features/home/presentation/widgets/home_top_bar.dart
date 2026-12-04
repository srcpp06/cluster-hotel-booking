import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../auth/domain/entities/user.dart';

/// "Home - topbar": signed-in (avatar, name, wishlist, notifications) or
/// guest (logo, "Welcome to Cluster", Log In).
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    super.key,
    required this.user,
    required this.onLogin,
    required this.onWishlist,
    required this.onNotifications,
    this.hasNotification = true,
  });

  final User? user;
  final VoidCallback onLogin;
  final VoidCallback onWishlist;
  final VoidCallback onNotifications;
  final bool hasNotification;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 75.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyscale30, width: .5),
        boxShadow: AppShadows.small,
      ),
      child: user == null ? _guest() : _signedIn(user!),
    );
  }

  Widget _signedIn(User u) => Row(
    children: [
      SizedBox(
        width: 52.r,
        height: 40.r,
        child: Stack(
          children: [
            Positioned(
              left: 12.r,
              child: ClipOval(
                child: Image.asset(u.avatarUrl ?? AppAssets.avatar, width: 40.r, height: 40.r, fit: BoxFit.cover),
              ),
            ),
            Container(
              width: 24.r,
              height: 24.r,
              padding: EdgeInsets.all(6.r),
              decoration: const BoxDecoration(color: AppColors.primary75, shape: BoxShape.circle),
              child: SvgPicture.asset(
                AppAssets.logo,
                colorFilter: const ColorFilter.mode(AppColors.greyscale0, BlendMode.srcIn),
              ),
            ),
          ],
        ),
      ),
      SizedBox(width: 12.w),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cluster', style: AppTextStyles.helper1.copyWith(color: AppColors.greyscale75)),
            Text(
              u.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.title2.copyWith(color: AppColors.greyscale150),
            ),
          ],
        ),
      ),
      SizedBox(width: 16.w),
      _ActionButton(icon: AppIcons.loveSolid, onTap: onWishlist),
      SizedBox(width: 8.w),
      _ActionButton(icon: AppIcons.notificationSolid, onTap: onNotifications, badge: hasNotification),
    ],
  );

  Widget _guest() => Row(
    children: [
      SvgPicture.asset(AppAssets.logo, width: 32.r, height: 32.r),
      SizedBox(width: 6.w),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to', style: AppTextStyles.helper1.copyWith(color: AppColors.greyscale75)),
            Text('Cluster', style: AppTextStyles.title1),
          ],
        ),
      ),
      Material(
        color: AppColors.greyscale100,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: onLogin,
          child: Container(
            height: 40.w,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            alignment: Alignment.center,
            child: Text('Log In', style: AppTextStyles.title2.copyWith(color: AppColors.greyscale0)),
          ),
        ),
      ),
    ],
  );
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.onTap, this.badge = false});

  final String icon;
  final VoidCallback onTap;
  final bool badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.r,
        height: 40.r,
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.greyscale30),
          boxShadow: AppShadows.xSmall,
        ),
        child: Stack(
          children: [
            Center(child: AppIcon(icon, size: 20)),
            if (badge)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 8.r,
                  height: 8.r,
                  decoration: const BoxDecoration(color: AppColors.badge, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
