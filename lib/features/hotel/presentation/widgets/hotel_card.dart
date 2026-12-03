import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/rounded_image.dart';
import '../../domain/entities/hotel.dart';

/// "Book - hotel/image" mosaic + "Book - hotel/list-info".
class HotelCard extends StatelessWidget {
  const HotelCard({
    super.key,
    required this.hotel,
    required this.wished,
    required this.onTap,
    required this.onWishlist,
  });

  final Hotel hotel;
  final bool wished;
  final VoidCallback onTap;
  final VoidCallback onWishlist;

  @override
  Widget build(BuildContext context) {
    final h = hotel;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HotelMosaic(images: h.images),
          SizedBox(height: 12.w),
          HotelInfo(hotel: h, wished: wished, onWishlist: onWishlist),
        ],
      ),
    );
  }
}

class HotelMosaic extends StatelessWidget {
  const HotelMosaic({super.key, required this.images, this.height = 160});

  final List<String> images;
  final double height;

  @override
  Widget build(BuildContext context) {
    const r4 = Radius.circular(4), r16 = Radius.circular(16), r0 = Radius.zero;
    final small = (height - 6) / 2;
    return SizedBox(
      height: height.w,
      child: Row(
        children: [
          Expanded(
            child: RoundedImage(
              images[0],
              height: height,
              overlay: 0,
              radius: const BorderRadius.only(topLeft: r16, topRight: r4, bottomRight: r4, bottomLeft: r16),
            ),
          ),
          SizedBox(width: 6.w),
          SizedBox(
            width: 80.w,
            child: Column(
              children: [
                RoundedImage(
                  images[1],
                  height: small,
                  overlay: 0,
                  radius: const BorderRadius.only(topLeft: r4, topRight: r16, bottomRight: r0, bottomLeft: r4),
                ),
                SizedBox(height: 6.w),
                RoundedImage(
                  images[2],
                  height: small,
                  overlay: 0,
                  radius: const BorderRadius.only(topLeft: r4, topRight: r0, bottomRight: r16, bottomLeft: r4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HotelInfo extends StatelessWidget {
  const HotelInfo({super.key, required this.hotel, required this.wished, required this.onWishlist});

  final Hotel hotel;
  final bool wished;
  final VoidCallback onWishlist;

  @override
  Widget build(BuildContext context) {
    final h = hotel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(h.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.title1),
            ),
            SizedBox(width: 4.w),
            GestureDetector(
              onTap: onWishlist,
              child: wished ? const AppIcon(AppIcons.loveSolid, color: AppColors.accent) : const AppIcon(AppIcons.love),
            ),
          ],
        ),
        SizedBox(height: 4.w),
        Row(
          children: [
            Expanded(
              child: Text(h.location, style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75)),
            ),
            SizedBox(width: 10.w),
            if (h.roomsLeft <= 3)
              Text('Only ${h.roomsLeft} room left', style: AppTextStyles.paragraph2.copyWith(color: AppColors.accent)),
          ],
        ),
        SizedBox(height: 4.w),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(Fmt.price(h.pricePerNight), style: AppTextStyles.title1),
            SizedBox(width: 4.w),
            Text('/night', style: AppTextStyles.paragraph1),
            const Spacer(),
            const AppIcon(AppIcons.starSolid, size: 16, color: AppColors.star),
            SizedBox(width: 4.w),
            Text(h.rating.toStringAsFixed(1), style: AppTextStyles.paragraph1),
            SizedBox(width: 4.w),
            Text('(${h.reviewCount})', style: AppTextStyles.paragraph1),
          ],
        ),
      ],
    );
  }
}
