import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/rounded_image.dart';
import '../../domain/entities/hotel.dart';

/// "4.9/5" headline with the star badge.
class RatingHeadline extends StatelessWidget {
  const RatingHeadline({super.key, required this.rating, this.badge = true});

  final double rating;

  /// Yellow round badge (detail card) vs bare 20px star (review page).
  final bool badge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.w,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badge)
            Container(
              width: 32.r,
              height: 32.r,
              decoration: const BoxDecoration(color: AppColors.warning10, shape: BoxShape.circle),
              child: const AppIcon(AppIcons.starSolid, size: 16, color: AppColors.star),
            )
          else
            const AppIcon(AppIcons.starSolid, size: 20, color: AppColors.star),
          SizedBox(width: (badge ? 8 : 4).w),
          Text.rich(
            TextSpan(
              text: rating.toStringAsFixed(1),
              children: [
                TextSpan(
                  text: '/5',
                  style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale100),
                ),
              ],
            ),
            style: AppTextStyles.headline3,
          ),
        ],
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.review, this.photoHeight = 80});

  final Review review;
  final double photoHeight;

  @override
  Widget build(BuildContext context) {
    final r = review;
    final grey = AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            RoundedImage(
              r.avatar,
              width: 40,
              height: 40,
              overlay: 0,
              radius: const BorderRadius.all(Radius.circular(12)),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.author, style: AppTextStyles.title2),
                  Text(r.memberSince, style: grey),
                ],
              ),
            ),
            const AppIcon(AppIcons.starSolid, size: 16),
            SizedBox(width: 4.w),
            Text(r.rating.toStringAsFixed(1), style: AppTextStyles.paragraph2),
          ],
        ),
        SizedBox(height: 12.w),
        Text(r.comment, style: AppTextStyles.paragraph2),
        if (r.photos.isNotEmpty) ...[
          SizedBox(height: 12.w),
          Row(
            children: [
              for (final (i, p) in r.photos.indexed) ...[
                if (i > 0) SizedBox(width: 8.w),
                Expanded(
                  child: RoundedImage(
                    p,
                    height: photoHeight,
                    overlay: 0,
                    radius: const BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ],
            ],
          ),
        ],
        SizedBox(height: 12.w),
        Row(
          children: [
            Expanded(child: Text(r.postedAgo, style: grey)),
            Text(r.roomName, style: grey),
          ],
        ),
      ],
    );
  }
}

/// Rating summary + horizontally scrolling reviews ("Book - hotel/detail").
/// Guests see the reviews blurred behind a "Log in for get benefit" card.
class ReviewsSection extends StatelessWidget {
  const ReviewsSection({
    super.key,
    required this.rating,
    required this.count,
    required this.reviews,
    required this.onViewMore,
    this.locked = false,
    this.onLogin,
  });

  final double rating;
  final int count;
  final List<Review> reviews;
  final VoidCallback onViewMore;
  final bool locked;
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    // Sized by the tallest card, so wrapped text never overflows a fixed box.
    final list = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: locked ? const NeverScrollableScrollPhysics() : null,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, r) in reviews.indexed) ...[
              if (i > 0) SizedBox(width: 16.w),
              SizedBox(
                width: 280.w,
                child: ReviewCard(review: r),
              ),
            ],
          ],
        ),
      ),
    );
    return Column(
      children: [
        SizedBox(height: 16.w),
        RatingHeadline(rating: rating),
        SizedBox(height: 8.w),
        Text('Rating ($count)', style: AppTextStyles.paragraph1),
        SizedBox(height: 8.w),
        AppButton.secondary(
          label: 'View more',
          size: AppButtonSize.small,
          expand: false,
          onPressed: locked ? null : onViewMore,
          labelStyle: AppTextStyles.label.copyWith(color: locked ? AppColors.greyscale50 : null),
        ),
        SizedBox(height: 16.w),
        if (!locked)
          list
        else
          ClipRect(
            child: Stack(
              alignment: Alignment.center,
              children: [
                ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), child: list),
                LoginBenefitCard(onLogin: onLogin ?? () {}, compact: true),
              ],
            ),
          ),
      ],
    );
  }
}

/// "App - guest": invitation to sign in.
class LoginBenefitCard extends StatelessWidget {
  const LoginBenefitCard({super.key, required this.onLogin, this.compact = false});

  final VoidCallback onLogin;

  /// Stacked 198px variant shown over blurred reviews.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final title = Text(
      'Log in for get benefit',
      textAlign: compact ? TextAlign.center : TextAlign.start,
      style: AppTextStyles.title1,
    );
    final subtitle = Text(
      'Get discount and comfort booking',
      textAlign: compact ? TextAlign.center : TextAlign.start,
      style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75),
    );
    final button = Material(
      color: AppColors.greyscale100,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onLogin,
        child: Container(
          constraints: BoxConstraints(minHeight: 48.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          alignment: Alignment.center,
          child: Text('Log In', style: AppTextStyles.label.copyWith(color: AppColors.greyscale0)),
        ),
      ),
    );
    return Container(
      width: compact ? 198.w : null,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1C202B).withValues(alpha: .06),
            offset: const Offset(0, 6),
            blurRadius: 10,
            spreadRadius: -2,
          ),
        ],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyscale15),
      ),
      child: compact
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                title,
                SizedBox(height: 4.w),
                subtitle,
                SizedBox(height: 16.w),
                button,
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      SizedBox(height: 4.w),
                      subtitle,
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                button,
              ],
            ),
    );
  }
}
