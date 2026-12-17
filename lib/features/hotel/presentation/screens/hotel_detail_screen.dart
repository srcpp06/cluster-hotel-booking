import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/gallery_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/policy_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/facility_tile.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/review_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/wishlist_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HotelDetailScreen extends StatefulWidget {
  final Hotel hotel;

  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Bosh sahifadagi "Search history" uchun
    context.read<SearchCubit>().addViewed(widget.hotel);
  }

  @override
  Widget build(BuildContext context) {
    final hotel = widget.hotel;
    final q = context.select((SearchCubit c) => c.state.query);
    final loggedIn = context.select((AuthCubit c) => c.state.isLoggedIn);
    final colors = context.appColors;
    final s = Gap(24.h);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
              child: Column(
                children: [
                  AppHeader(
                    title: 'Hotel detail',
                    actions: [WishlistButton(hotel: hotel)],
                  ),
                  DateSummaryBar(
                    checkIn: q.checkIn,
                    nights: q.nights,
                    rooms: q.rooms,
                    attached: true,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.checkInDate),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
                children: [
                  if (!loggedIn) ...[
                    LoginBenefitBanner(
                      onLogin: () => Navigator.pushNamed(
                        context,
                        AppRoutes.signIn,
                        arguments: true,
                      ),
                    ),
                    s,
                  ],
                  Text(
                    hotel.name,
                    style: context.textStyles.headline4.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < hotel.stars; i++)
                        Icon(
                          Icons.star_rounded,
                          size: 16.r,
                          color: colors.warning90,
                        ),
                      Gap(8.w),
                      Text(
                        hotel.location,
                        style: context.textStyles.paragraph1.copyWith(
                          color: colors.greyscale75,
                        ),
                      ),
                    ],
                  ),
                  Gap(12.h),
                  ImageCarousel(
                    images: hotel.images,
                    height: 240.h,
                    onTap: (i) => Navigator.pushNamed(
                      context,
                      AppRoutes.gallery,
                      arguments: GalleryArgs(
                        title: hotel.name,
                        images: hotel.images,
                        initialIndex: i,
                      ),
                    ),
                  ),
                  s,
                  const SectionTitle('Popular Facilities'),
                  Gap(12.h),
                  FacilityGrid(items: hotel.facilities.take(8).toList()),
                  Gap(12.h),
                  AppButton.outline(
                    text: 'View more',
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.facilities,
                      arguments: hotel,
                    ),
                  ),
                  s,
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
                        SizedBox(
                          height: 250.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: hotel.reviews.length,
                            separatorBuilder: (_, _) => Gap(16.w),
                            itemBuilder: (_, i) => SizedBox(
                              width: 260.w,
                              child: ReviewCard(
                                review: hotel.reviews[i],
                                compact: true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  s,
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${hotel.city}, Indonesia',
                                    style: context.textStyles.title1.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: colors.greyscale100,
                                    ),
                                  ),
                                  Gap(4.h),
                                  Text(
                                    hotel.address,
                                    style: context.textStyles.paragraph2
                                        .copyWith(color: colors.greyscale75),
                                  ),
                                ],
                              ),
                            ),
                            Gap(12.w),
                            AppImage(
                              'assets/images/map.jpg',
                              width: 80.r,
                              height: 80.r,
                            ),
                          ],
                        ),
                        Gap(12.h),
                        AppButton.outline(
                          text: 'View on Map',
                          width: 120.w,
                          height: 40.h,
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.hotelLocation,
                            arguments: hotel,
                          ),
                        ),
                      ],
                    ),
                  ),
                  s,
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionTitle('Cool place nearby'),
                        Text(
                          'Distances shown are based on straight line distances. '
                          'Actual travel distances may vary.',
                          style: context.textStyles.paragraph2.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                        Gap(12.h),
                        for (final p in hotel.nearby.take(3))
                          NearbyTile(place: p),
                        Gap(8.h),
                        AppButton.outline(
                          text: 'View more',
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.nearby,
                            arguments: hotel,
                          ),
                        ),
                      ],
                    ),
                  ),
                  s,
                  AppCard(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.policy,
                      arguments: hotel,
                    ),
                    child: const PolicyContent(limit: 3),
                  ),
                ],
              ),
            ),
            _ChooseRoomBar(hotel: hotel),
          ],
        ),
      ),
    );
  }
}

class _ChooseRoomBar extends StatelessWidget {
  final Hotel hotel;

  const _ChooseRoomBar({required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 12.h),
      decoration: BoxDecoration(
        color: context.appColors.greyscale0,
        border: Border(top: BorderSide(color: context.appColors.greyscale30)),
      ),
      child: AppButton(
        text: 'Choose room',
        onPressed: () =>
            Navigator.pushNamed(context, AppRoutes.roomList, arguments: hotel),
      ),
    );
  }
}

class NearbyTile extends StatelessWidget {
  final NearbyPlace place;

  const NearbyTile({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          IconBox(
            icon: Icons.location_on_outlined,
            background: Color(place.colorValue),
            iconColor: Colors.white,
          ),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  style: context.textStyles.paragraph1.copyWith(
                    color: colors.greyscale100,
                  ),
                ),
                Text(
                  place.category,
                  style: context.textStyles.paragraph2.copyWith(
                    color: colors.greyscale75,
                  ),
                ),
              ],
            ),
          ),
          Text(
            place.distance,
            style: context.textStyles.paragraph2.copyWith(
              color: colors.greyscale100,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Choose room" pastki tugmasi bilan oddiy sahifa karkasi (facilities, reviews, ...).
class ChooseRoomScaffold extends StatelessWidget {
  final Hotel hotel;
  final String title;
  final Widget body;

  const ChooseRoomScaffold({
    super.key,
    required this.hotel,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(title: title, subtitle: hotel.name),
            ),
            Expanded(child: body),
            _ChooseRoomBar(hotel: hotel),
          ],
        ),
      ),
    );
  }
}
