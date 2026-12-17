import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/wishlist_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final q = context.select((SearchCubit c) => c.state.query);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
              child: Column(
                children: [
                  const AppHeader(title: 'Wishlist'),
                  DateSummaryBar(
                    checkIn: q.checkIn,
                    nights: q.nights,
                    rooms: q.rooms,
                    attached: true,
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<WishlistCubit, List<Hotel>>(
                builder: (context, hotels) {
                  if (hotels.isEmpty) {
                    return EmptyState(
                      icon: Icons.favorite_border_rounded,
                      title: 'Your wishlist is empty',
                      message: 'Tap the heart on any hotel to save it here.',
                      action: AppButton(
                        text: 'Explore hotels',
                        width: 160.w,
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.hotelList,
                          arguments: 'Bali',
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: EdgeInsets.all(24.r),
                    itemCount: hotels.length,
                    separatorBuilder: (_, _) => Gap(24.h),
                    itemBuilder: (_, i) => HotelCard(
                      hotel: hotels[i],
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.hotelDetail,
                        arguments: hotels[i],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
