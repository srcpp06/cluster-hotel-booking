import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/gallery_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_list_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/facility_tile.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/review_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RoomDetailArgs {
  final Hotel hotel;
  final RoomType room;

  const RoomDetailArgs({required this.hotel, required this.room});
}

class RoomDetailScreen extends StatelessWidget {
  final RoomDetailArgs args;

  const RoomDetailScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final room = args.room;
    final hotel = args.hotel;
    final colors = context.appColors;
    Widget policy(bool ok, String text) => Expanded(
      child: AppCard(
        shadow: false,
        padding: EdgeInsets.all(12.r),
        child: Row(
          children: [
            Icon(
              ok ? Icons.check_rounded : Icons.close_rounded,
              size: 18.r,
              color: ok ? colors.primary90 : colors.greyscale75,
            ),
            Gap(8.w),
            Text(
              text,
              style: context.textStyles.paragraph2.copyWith(
                color: colors.greyscale100,
              ),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(
                title: '${room.name} room',
                subtitle: hotel.name,
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                children: [
                  ImageCarousel(
                    images: room.images,
                    height: 240.h,
                    onTap: (i) => Navigator.pushNamed(
                      context,
                      AppRoutes.gallery,
                      arguments: GalleryArgs(
                        title: room.name,
                        images: room.images,
                        initialIndex: i,
                      ),
                    ),
                  ),
                  Gap(12.h),
                  RoomSpecs(room: room),
                  Gap(24.h),
                  const SectionTitle('Bedroom'),
                  Gap(12.h),
                  FacilityGrid(items: room.bedroom),
                  Gap(24.h),
                  const SectionTitle('Bathroom'),
                  Gap(12.h),
                  FacilityGrid(items: room.bathroom),
                  Gap(24.h),
                  const SectionTitle('Accommodation policy'),
                  Gap(12.h),
                  Row(
                    spacing: 8.w,
                    children: [
                      policy(room.refundable, 'Refund'),
                      policy(room.refundable, 'Reschedule'),
                    ],
                  ),
                  Gap(24.h),
                  AppCard(
                    child: Column(
                      children: [
                        RatingSummary(
                          rating: hotel.rating,
                          count: hotel.reviewCount,
                          onViewMore: () => Navigator.pushNamed(
                            context,
                            AppRoutes.reviews,
                            arguments: hotel,
                          ),
                        ),
                        Gap(16.h),
                        for (final r in hotel.reviews.take(2)) ...[
                          ReviewCard(review: r, compact: true),
                          Gap(16.h),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 12.h),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: colors.greyscale30)),
              ),
              child: AppButton(
                text: 'Choose room',
                onPressed: () =>
                    chooseOffer(context, hotel, room, room.offers.first),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
