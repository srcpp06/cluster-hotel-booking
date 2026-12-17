import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/my_bookings_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/booking_card.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class BookingDetailScreen extends StatelessWidget {
  final String bookingId;

  const BookingDetailScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    final booking = context.select(
      (BookingsCubit c) => c.state.byId(bookingId),
    );
    if (booking == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final b = booking;
    final colors = context.appColors;

    Widget navTile(
      String title,
      String subtitle,
      VoidCallback onTap, {
      Widget? leading,
    }) => InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            if (leading != null) ...[leading, Gap(12.w)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textStyles.title2.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: colors.greyscale100),
          ],
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            AppHeader(
              title: 'Booking Detail',
              subtitle: 'Booking ID ${b.id}',
              actions: [
                IconButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.helpCenter),
                  icon: Icon(Icons.help_outline, color: colors.greyscale100),
                ),
              ],
            ),
            Gap(16.h),
            AppCard(
              child: Column(
                children: [
                  Text(
                    b.roomNumber,
                    style: context.textStyles.headline3.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    'No Room',
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            Gap(16.h),
            AppCard(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.hotelDetail,
                arguments: b.hotel,
              ),
              child: HotelMiniTile(
                image: b.room.images.first,
                title: b.hotel.name,
                subtitle: b.offer.name,
                extra: '${AppFormatters.nights(b.nights)} • ${b.rooms} Room',
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: colors.greyscale100,
                ),
              ),
            ),
            Gap(16.h),
            AppCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _DateBlock(
                          label: 'Check-in',
                          date: b.checkIn,
                          time: '14:00 - 23:59',
                        ),
                      ),
                      _DateBlock(
                        label: 'Check-out',
                        date: b.checkOut,
                        time: '12:00',
                        end: true,
                      ),
                    ],
                  ),
                  const DashedDivider(),
                  InfoRow(label: 'Guest name', value: b.guest.guestName),
                  Gap(12.h),
                  _StatusAction(booking: b),
                ],
              ),
            ),
            if (b.status == BookingStatus.completed) ...[
              Gap(16.h),
              b.userRating == null
                  ? RateStayTile(booking: b)
                  : AppCard(
                      child: Row(
                        children: [
                          Icon(Icons.star_rounded, color: colors.warning90),
                          Gap(8.w),
                          Expanded(
                            child: Text(
                              'You rated ${b.userRating!.toStringAsFixed(0)}/5'
                              '${b.userReview!.isEmpty ? '' : ' — "${b.userReview}"'}',
                              style: context.textStyles.paragraph1.copyWith(
                                color: colors.greyscale100,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
            Gap(16.h),
            AppCard(
              child: navTile(
                AppFormatters.money(b.total),
                'Payment detail • ${b.status == BookingStatus.refunded ? 'Refunded' : 'Paid'}',
                () => Navigator.pushNamed(
                  context,
                  AppRoutes.paymentDetail,
                  arguments: b,
                ),
                leading: b.payment.isPaypal
                    ? Icon(
                        Icons.paypal,
                        color: const Color(0xFF003087),
                        size: 24.r,
                      )
                    : Icon(
                        Icons.credit_card,
                        color: colors.greyscale100,
                        size: 24.r,
                      ),
              ),
            ),
            Gap(16.h),
            AppCard(
              child: Column(
                children: [
                  navTile(
                    'Refund & Reschedule',
                    'View to learn more',
                    () => Navigator.pushNamed(
                      context,
                      AppRoutes.refundReschedule,
                      arguments: b.id,
                    ),
                  ),
                  Divider(color: colors.greyscale30),
                  navTile(
                    'Accommodation policy',
                    'Check-in, check-out, pets, etc',
                    () => Navigator.pushNamed(
                      context,
                      AppRoutes.policy,
                      arguments: b.hotel,
                    ),
                  ),
                ],
              ),
            ),
            Gap(16.h),
            AppCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Need help?',
                          style: context.textStyles.title2.copyWith(
                            fontWeight: FontWeight.w500,
                            color: colors.greyscale100,
                          ),
                        ),
                        Text(
                          'Chat with Customer Care',
                          style: context.textStyles.paragraph2.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppButton.outline(
                    text: 'Chat',
                    width: 64.w,
                    height: 40.h,
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.chat),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateBlock extends StatelessWidget {
  final String label;
  final DateTime date;
  final String time;
  final bool end;

  const _DateBlock({
    required this.label,
    required this.date,
    required this.time,
    this.end = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: end
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textStyles.paragraph2.copyWith(
            color: colors.greyscale75,
          ),
        ),
        Gap(4.h),
        Text(
          AppFormatters.date(date),
          style: context.textStyles.title2.copyWith(color: colors.greyscale100),
        ),
        Gap(4.h),
        Text(
          time,
          style: context.textStyles.paragraph2.copyWith(
            color: colors.greyscale100,
          ),
        ),
      ],
    );
  }
}

/// Holatga qarab amal: check-in qilish, muddatidan oldin chiqish yoki shunchaki holat.
class _StatusAction extends StatelessWidget {
  final Booking booking;

  const _StatusAction({required this.booking});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookingsCubit>();
    final today = AppFormatters.dateOnly(DateTime.now());
    switch (booking.status) {
      case BookingStatus.waitingCheckIn:
        final canCheckIn = !booking.checkIn.isAfter(today);
        return canCheckIn
            ? AppButton(
                text: 'Check-in now',
                onPressed: () async {
                  await cubit.checkIn(booking);
                  if (context.mounted) {
                    showAppSnack(context, 'Checked in. Enjoy your stay!');
                  }
                },
              )
            : const StatusPill(status: BookingStatus.waitingCheckIn);
      case BookingStatus.checkedIn:
        return AppButton.outline(
          text: 'Check-out early',
          onPressed: () async {
            final ok = await showConfirmSheet(
              context,
              title: 'Check-out early',
              message: 'Are you sure you want to check-out now?',
              confirmText: 'Check-out',
            );
            if (ok) await cubit.checkOutEarly(booking);
          },
        );
      default:
        return StatusPill(status: booking.status);
    }
  }
}
