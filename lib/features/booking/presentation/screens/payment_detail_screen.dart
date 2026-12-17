import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentDetailScreen extends StatelessWidget {
  final Booking booking;

  const PaymentDetailScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final colors = context.appColors;
    final refunded = b.status == BookingStatus.refunded;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            AppHeader(title: 'Payment detail', subtitle: 'Booking ID ${b.id}'),
            Gap(16.h),
            AppCard(
              child: Column(
                children: [
                  Icon(
                    refunded ? Icons.replay_circle_filled : Icons.check_circle,
                    size: 48.r,
                    color: refunded ? colors.error90 : colors.primary90,
                  ),
                  Gap(8.h),
                  Text(
                    AppFormatters.money(b.total),
                    style: context.textStyles.headline3.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    refunded ? 'Refunded' : 'Paid',
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            Gap(16.h),
            AppCard(
              child: Column(
                children: [
                  InfoRow(
                    label: 'Method',
                    value: b.payment.isPaypal ? 'PayPal' : 'Credit Card',
                  ),
                  InfoRow(label: 'Account', value: b.payment.title),
                  InfoRow(label: 'Name', value: b.payment.subtitle),
                  const DashedDivider(),
                  InfoRow(
                    label: '${b.offer.name} x ${b.nights}',
                    value: AppFormatters.money(b.roomPrice),
                  ),
                  InfoRow(
                    label: 'Tax & fee',
                    value: AppFormatters.money(b.tax),
                  ),
                  InfoRow(
                    label: 'Total',
                    value: AppFormatters.money(b.total),
                    boldValue: true,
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
