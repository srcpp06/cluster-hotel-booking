import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// "Booking ID 1234567890  $510" kartochkasi (Home, Active bookings, History).
class BookingCard extends StatelessWidget {
  final Booking booking;
  final bool showRoomNo;
  final bool showStatus;
  final Widget? footer;

  const BookingCard({
    super.key,
    required this.booking,
    this.showRoomNo = true,
    this.showStatus = true,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final b = booking;
    final label = context.textStyles.paragraph1.copyWith(
      color: colors.greyscale75,
    );
    final value = context.textStyles.title2.copyWith(
      color: colors.greyscale100,
    );
    return AppCard(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.bookingDetail,
        arguments: b.id,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('Booking ID ${b.id}', style: label)),
              Text(AppFormatters.money(b.total), style: value),
            ],
          ),
          if (showRoomNo) ...[
            Gap(12.h),
            Row(
              children: [
                Expanded(child: Text('No. room', style: label)),
                Text(b.roomNumber, style: value),
              ],
            ),
          ],
          Gap(12.h),
          AppCard(
            shadow: false,
            padding: EdgeInsets.all(14.r),
            child: HotelMiniTile(
              image: b.room.images.first,
              title: b.hotel.name,
              subtitle: b.offer.name,
              greenTitle: true,
            ),
          ),
          Gap(12.h),
          Row(
            children: [
              Text(AppFormatters.date(b.checkIn), style: value),
              const Spacer(),
              Text(
                '${AppFormatters.nights(b.nights)} • ${b.rooms} Room',
                style: label,
              ),
            ],
          ),
          if (showStatus) ...[Gap(12.h), StatusPill(status: b.status)],
          if (footer != null) ...[Gap(12.h), footer!],
        ],
      ),
    );
  }
}

/// Holat ko'rsatkichi: "Waiting check-in", "Completed" ...
class StatusPill extends StatelessWidget {
  final BookingStatus status;

  const StatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final (bg, fg) = switch (status) {
      BookingStatus.checkedIn => (colors.primary0, colors.primary100),
      BookingStatus.refunded => (colors.error10, colors.error90),
      _ => (colors.greyscale50, colors.greyscale75),
    };
    return Container(
      width: double.infinity,
      height: 48.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        status.label,
        style: context.textStyles.title2.copyWith(color: fg),
      ),
    );
  }
}
