import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/review_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Sharhlar: yulduz soni bo'yicha filtrlash mumkin.
class HotelReviewsScreen extends StatefulWidget {
  final Hotel hotel;

  const HotelReviewsScreen({super.key, required this.hotel});

  @override
  State<HotelReviewsScreen> createState() => _HotelReviewsScreenState();
}

class _HotelReviewsScreenState extends State<HotelReviewsScreen> {
  int? _stars;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final reviews = widget.hotel.reviews
        .where((r) => _stars == null || r.rating.floor() == _stars)
        .toList();

    Widget chip(String text, int? value, {bool icon = true}) {
      final selected = _stars == value;
      return GestureDetector(
        onTap: () => setState(() => _stars = value),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: selected ? colors.greyscale100 : colors.greyscale0,
            borderRadius: BorderRadius.circular(100.r),
            border: Border.all(color: colors.greyscale30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon) ...[
                Icon(
                  Icons.star_border_rounded,
                  size: 18.r,
                  color: selected ? colors.greyscale0 : colors.greyscale75,
                ),
                Gap(4.w),
              ],
              Text(
                text,
                style: context.textStyles.paragraph1.copyWith(
                  color: selected ? colors.greyscale0 : colors.greyscale75,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ChooseRoomScaffold(
      hotel: widget.hotel,
      title: 'Hotel review',
      body: ListView(
        padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
        children: [
          AppCard(
            child: Column(
              children: [
                RatingSummary(
                  rating: widget.hotel.rating,
                  count: widget.hotel.reviewCount,
                ),
                Gap(16.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 8.w,
                    children: [
                      chip('All', null, icon: false),
                      for (var s = 5; s >= 1; s--) chip('$s', s),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Gap(16.h),
          if (reviews.isEmpty)
            const EmptyState(
              icon: Icons.rate_review_outlined,
              title: 'No review',
              message: 'There is no review with this rating yet.',
            ),
          for (final r in reviews) ...[
            ReviewCard(review: r),
            Divider(height: 32.h, color: colors.greyscale30),
          ],
        ],
      ),
    );
  }
}
