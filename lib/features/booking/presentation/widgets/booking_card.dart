import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/rounded_image.dart';
import '../../domain/entities/booking.dart';

/// "my booking - sections v1": booking id + total, hotel tile, stay dates
/// and a status button.
class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, this.onTap, this.onAction});

  final Booking booking;
  final VoidCallback? onTap;

  /// Action of the status button; `null` renders it disabled.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final grey = AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: AppShadows.medium,
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.greyscale15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text('Booking ID ${b.id}', style: grey)),
                SizedBox(width: 12.w),
                Text(Fmt.price(b.total), style: AppTextStyles.title2),
              ],
            ),
            SizedBox(height: 12.w),
            HotelRoomTile(image: b.room.images.first, hotel: b.hotel.name, room: b.offer.name),
            SizedBox(height: 12.w),
            Row(
              children: [
                Expanded(child: Text(Fmt.date(b.checkIn), style: AppTextStyles.title2)),
                Text(Fmt.nights(b.nights), style: grey),
                SizedBox(width: 4.w),
                Text('•', style: grey),
                SizedBox(width: 4.w),
                Text(Fmt.rooms(b.rooms), style: grey),
              ],
            ),
            SizedBox(height: 12.w),
            AppButton(label: b.status.label, onPressed: onAction, labelStyle: AppTextStyles.title2),
          ],
        ),
      ),
    );
  }
}

/// 92px card with a 60px photo, hotel name (green) and room name.
class HotelRoomTile extends StatelessWidget {
  const HotelRoomTile({super.key, required this.image, required this.hotel, required this.room});

  final String image;
  final String hotel;
  final String room;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppShadows.small,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyscale15),
      ),
      child: Row(
        children: [
          RoundedImage(image, width: 60, height: 60),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(hotel, style: AppTextStyles.title2.copyWith(color: AppColors.primary75)),
                Text(room, style: AppTextStyles.paragraph2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
