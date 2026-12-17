import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/wishlist_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Mehmonxonalar ro'yxatidagi kartochka: katta rasm + 2 ta kichik rasm.
class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback onTap;

  const HotelCard({super.key, required this.hotel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final imgs = hotel.images;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 160.h,
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: AppImage(imgs[0], height: 160.h, radius: 16.r),
                ),
                Gap(6.w),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: AppImage(
                          imgs[1 % imgs.length],
                          width: double.infinity,
                          radius: 12.r,
                        ),
                      ),
                      Gap(6.h),
                      Expanded(
                        child: AppImage(
                          imgs[2 % imgs.length],
                          width: double.infinity,
                          radius: 12.r,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Gap(12.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  hotel.name,
                  style: context.textStyles.title1.copyWith(
                    color: colors.greyscale100,
                  ),
                ),
              ),
              WishlistButton(hotel: hotel, bordered: false),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  hotel.location,
                  style: context.textStyles.paragraph1.copyWith(
                    color: colors.greyscale75,
                  ),
                ),
              ),
              if (hotel.roomsLeft <= 3)
                Text(
                  'Only ${hotel.roomsLeft} room left',
                  style: context.textStyles.paragraph2.copyWith(
                    color: colors.accent,
                  ),
                ),
            ],
          ),
          Gap(4.h),
          Row(
            children: [
              Text(
                AppFormatters.money(hotel.pricePerNight),
                style: context.textStyles.title1.copyWith(
                  color: colors.greyscale100,
                ),
              ),
              Text(
                ' /night',
                style: context.textStyles.paragraph1.copyWith(
                  color: colors.greyscale100,
                ),
              ),
              const Spacer(),
              RatingText(rating: hotel.rating, count: hotel.reviewCount),
            ],
          ),
        ],
      ),
    );
  }
}

/// ★ 5.0 (100)
class RatingText extends StatelessWidget {
  final double rating;
  final int? count;

  const RatingText({super.key, required this.rating, this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.star_rounded,
          size: 18.r,
          color: context.appColors.warning90,
        ),
        Gap(4.w),
        Text(
          '${rating.toStringAsFixed(1)}${count != null ? ' ($count)' : ''}',
          style: context.textStyles.paragraph1.copyWith(
            color: context.appColors.greyscale100,
          ),
        ),
      ],
    );
  }
}

/// Kichik rasm + nom + izoh (Search history, booking kartochkalari).
class HotelMiniTile extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String? extra;
  final bool greenTitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const HotelMiniTile({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.extra,
    this.greenTitle = false,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          AppImage(image, width: 60.r, height: 60.r, radius: 8.r),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.title2.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: greenTitle ? 14 : 16,
                    color: greenTitle ? colors.primary90 : colors.greyscale100,
                  ),
                ),
                Gap(2.h),
                Text(
                  subtitle,
                  style:
                      (greenTitle
                              ? context.textStyles.paragraph2
                              : context.textStyles.paragraph1)
                          .copyWith(
                            color: greenTitle
                                ? colors.greyscale100
                                : colors.greyscale75,
                          ),
                ),
                if (extra != null)
                  Text(
                    extra!,
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
