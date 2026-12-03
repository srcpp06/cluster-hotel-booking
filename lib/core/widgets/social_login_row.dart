import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';

enum SocialProvider { google, facebook, apple }

/// Google / Facebook / Apple pill buttons.
class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key, required this.onPressed});

  final ValueChanged<SocialProvider> onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final p in SocialProvider.values) ...[
          if (p.index > 0) SizedBox(width: 12.w),
          Expanded(
            child: _SocialButton(provider: p, onTap: () => onPressed(p)),
          ),
        ],
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.provider, required this.onTap});

  final SocialProvider provider;
  final VoidCallback onTap;

  String get _asset => switch (provider) {
    SocialProvider.google => AppAssets.google,
    SocialProvider.facebook => AppAssets.facebook,
    SocialProvider.apple => AppAssets.apple,
  };

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(1000.r);
    return Container(
      height: 52.w,
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: radius,
        border: Border.all(color: AppColors.greyscale30),
        boxShadow: AppShadows.xSmall,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Center(
            child: SvgPicture.asset(_asset, width: 24.r, height: 24.r),
          ),
        ),
      ),
    );
  }
}
