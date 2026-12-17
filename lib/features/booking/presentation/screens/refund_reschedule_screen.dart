import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/segmented_tabs.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/check_in_date_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/help_center_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RefundRescheduleScreen extends StatefulWidget {
  final String bookingId;

  const RefundRescheduleScreen({super.key, required this.bookingId});

  @override
  State<RefundRescheduleScreen> createState() => _RefundRescheduleScreenState();
}

class _RefundRescheduleScreenState extends State<RefundRescheduleScreen> {
  int _tab = 0;
  bool _loading = false;

  Future<void> _refund(Booking b) async {
    final ok = await showConfirmSheet(
      context,
      title: 'Refund booking',
      message:
          '${AppFormatters.money(b.total)} will be returned to ${b.payment.title}.',
      confirmText: 'Refund',
      danger: true,
    );
    if (!ok || !mounted) return;
    setState(() => _loading = true);
    await context.read<BookingsCubit>().refund(b);
    if (!mounted) return;
    setState(() => _loading = false);
    showAppSnack(context, 'Refund requested successfully');
    Navigator.pop(context);
  }

  Future<void> _reschedule(Booking b) async {
    final date = await Navigator.pushNamed(
      context,
      AppRoutes.checkInDate,
      arguments: CalendarArgs(title: 'Reschedule date', initial: b.checkIn),
    );
    if (date is! DateTime || !mounted) return;
    setState(() => _loading = true);
    await context.read<BookingsCubit>().reschedule(b, date);
    if (!mounted) return;
    setState(() => _loading = false);
    showAppSnack(context, 'Rescheduled to ${AppFormatters.date(date)}');
  }

  @override
  Widget build(BuildContext context) {
    final b = context.select(
      (BookingsCubit c) => c.state.byId(widget.bookingId),
    );
    if (b == null) return const Scaffold();
    final colors = context.appColors;
    final allowed =
        b.offer.refundable && b.status == BookingStatus.waitingCheckIn;
    final isRefund = _tab == 0;
    final reason = !b.offer.refundable
        ? 'This room is non refundable'
        : b.status != BookingStatus.waitingCheckIn
        ? 'Only available before check-in'
        : null;

    return Scaffold(
      backgroundColor: colors.greyscale05,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Refund & Reschedule'),
            Gap(16.h),
            SegmentedTabs(
              items: const ['Refund', 'Reschedule'],
              selectedIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            Gap(16.h),
            AppCard(
              onTap: allowed && !_loading
                  ? () => isRefund ? _refund(b) : _reschedule(b)
                  : null,
              child: Row(
                children: [
                  IconBox(
                    icon: allowed ? Icons.check_rounded : Icons.close_rounded,
                    iconColor: allowed ? colors.greyscale100 : colors.error90,
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          allowed
                              ? (isRefund ? 'Can refund' : 'Can reschedule')
                              : (isRefund
                                    ? 'Cannot refund'
                                    : 'Cannot reschedule'),
                          style: context.textStyles.title2.copyWith(
                            fontWeight: FontWeight.w500,
                            color: colors.greyscale100,
                          ),
                        ),
                        Text(
                          reason ??
                              (isRefund
                                  ? 'This book can refund'
                                  : 'This book can reschedule'),
                          style: context.textStyles.paragraph1.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_loading)
                    SizedBox.square(
                      dimension: 20.r,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  else if (allowed)
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.greyscale100,
                    ),
                ],
              ),
            ),
            Gap(24.h),
            Text(
              'FAQs',
              style: context.textStyles.title1.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(12.h),
            ...HelpCenterScreen.faqs
                .where((f) => f.$1.contains(isRefund ? 'efund' : 'eschedule'))
                .map((f) => FaqTile(question: f.$1, answer: f.$2)),
          ],
        ),
      ),
    );
  }
}
