import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NearbyScreen extends StatelessWidget {
  final Hotel hotel;

  const NearbyScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return ChooseRoomScaffold(
      hotel: hotel,
      title: 'Cool place nearby',
      body: ListView(
        padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
        children: [
          Text(
            'Distances shown are based on straight line distances. '
            'Actual travel distances may vary.',
            style: context.textStyles.paragraph2.copyWith(
              color: context.appColors.greyscale75,
            ),
          ),
          Gap(16.h),
          for (final p in hotel.nearby) NearbyTile(place: p),
        ],
      ),
    );
  }
}
