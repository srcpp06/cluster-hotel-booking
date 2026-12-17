import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/facility_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HotelFacilitiesScreen extends StatelessWidget {
  final Hotel hotel;

  const HotelFacilitiesScreen({super.key, required this.hotel});

  static const _health = [
    Facility('Doctor', Icons.medical_services_outlined),
    Facility('Medicine', Icons.medication_outlined),
    Facility('Salon', Icons.content_cut),
    Facility('Barber', Icons.face_retouching_natural),
  ];
  static const _business = [
    Facility('Meeting room', Icons.groups_outlined),
    Facility('Business center', Icons.business_center_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return ChooseRoomScaffold(
      hotel: hotel,
      title: 'Hotel facilities',
      body: ListView(
        padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
        children: [
          const SectionTitle('Popular'),
          Gap(12.h),
          FacilityGrid(items: hotel.facilities),
          Gap(24.h),
          const SectionTitle('Health & Beauty'),
          Gap(12.h),
          const FacilityGrid(items: _health, showIcon: false),
          Gap(24.h),
          const SectionTitle('Business needs'),
          Gap(12.h),
          const FacilityGrid(items: _business, showIcon: false),
        ],
      ),
    );
  }
}
