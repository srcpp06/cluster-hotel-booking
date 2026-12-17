import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// ★ 4.9/5  Rating (100)  [View more]
class RatingSummary extends StatelessWidget {
  final double rating;
  final int count;
  final VoidCallback? onViewMore;

  const RatingSummary({
    super.key,
    required this.rating,
    required this.count,
    this.onViewMore,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.warning10,
              ),
              child: Icon(
                Icons.star_rounded,
                size: 20.r,
                color: colors.warning90,
              ),
            ),
            Gap(8.w),
            Text(
              rating.toStringAsFixed(1),
              style: context.textStyles.headline3.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Text(
              '/5',
              style: context.textStyles.paragraph1.copyWith(
                color: colors.greyscale100,
              ),
            ),
          ],
        ),
        Gap(4.h),
        Text(
          'Rating ($count)',
          style: context.textStyles.paragraph1.copyWith(
            color: colors.greyscale100,
          ),
        ),
        if (onViewMore != null) ...[
          Gap(12.h),
          AppButton.outline(
            text: 'View more',
            width: 100.w,
            height: 38.h,
            onPressed: onViewMore,
          ),
        ],
      ],
    );
  }
}

class ReviewCard extends StatelessWidget {
  final Review review;
  final bool compact;

  const ReviewCard({super.key, required this.review, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppImage(review.avatar, width: 40.r, height: 40.r, radius: 8.r),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.author,
                    style: context.textStyles.title2.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    review.joined,
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.star_rounded, size: 18.r, color: colors.greyscale100),
            Gap(4.w),
            Text(
              review.rating.toStringAsFixed(1),
              style: context.textStyles.paragraph2.copyWith(
                color: colors.greyscale100,
              ),
            ),
          ],
        ),
        Gap(12.h),
        Text(
          review.text,
          maxLines: compact ? 4 : null,
          overflow: compact ? TextOverflow.ellipsis : null,
          style: context.textStyles.paragraph2.copyWith(
            height: 1.5,
            color: colors.greyscale100,
          ),
        ),
        if (review.photos.isNotEmpty) ...[
          Gap(12.h),
          Row(
            spacing: 8.w,
            children: [
              for (final p in review.photos.take(3))
                Expanded(
                  child: AppImage(p, height: 80.h, radius: 8.r),
                ),
              for (var i = review.photos.length; i < 3; i++)
                const Expanded(child: SizedBox()),
            ],
          ),
        ],
        Gap(12.h),
        Row(
          children: [
            Text(
              review.postedAgo,
              style: context.textStyles.paragraph2.copyWith(
                color: colors.greyscale75,
              ),
            ),
            const Spacer(),
            Text(
              review.roomName,
              style: context.textStyles.paragraph2.copyWith(
                color: colors.greyscale75,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Mehmon uchun "Log in for get benefit" banneri.
class LoginBenefitBanner extends StatelessWidget {
  final VoidCallback onLogin;

  const LoginBenefitBanner({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Log in for get benefit',
                  style: context.textStyles.title1.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colors.greyscale100,
                  ),
                ),
                Text(
                  'Get discount and comfort booking',
                  style: context.textStyles.paragraph2.copyWith(
                    color: colors.greyscale75,
                  ),
                ),
              ],
            ),
          ),
          AppButton(
            text: 'Log In',
            type: AppButtonType.dark,
            width: 66.w,
            onPressed: onLogin,
          ),
        ],
      ),
    );
  }
}
