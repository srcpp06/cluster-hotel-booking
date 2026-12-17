import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Checkout tepasidagi xona kartochkasi; o'q tugmasi narx tafsilotini ochadi.
class CheckoutSummaryCard extends StatefulWidget {
  final Hotel hotel;
  final RoomOffer offer;
  final DateTime checkIn;
  final int nights;
  final int rooms;

  const CheckoutSummaryCard({
    super.key,
    required this.hotel,
    required this.offer,
    required this.checkIn,
    required this.nights,
    required this.rooms,
  });

  @override
  State<CheckoutSummaryCard> createState() => _CheckoutSummaryCardState();
}

class _CheckoutSummaryCardState extends State<CheckoutSummaryCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final roomPrice = w.offer.price * w.nights * w.rooms;
    final tax = (roomPrice * .02).roundToDouble();
    return Column(
      children: [
        AppCard(
          padding: EdgeInsets.all(14.r),
          child: Column(
            children: [
              HotelMiniTile(
                image: w.hotel.images.first,
                title: w.hotel.name,
                subtitle: w.offer.name,
                trailing: AppIconButton(
                  icon: _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 48.r,
                  onTap: () => setState(() => _open = !_open),
                ),
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 200),
                crossFadeState: _open
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: const SizedBox(width: double.infinity),
                secondChild: Column(
                  children: [
                    Divider(height: 24.h, color: context.appColors.greyscale30),
                    InfoRow(
                      label: 'Check-out',
                      value: AppFormatters.date(
                        w.checkIn.add(Duration(days: w.nights)),
                      ),
                    ),
                    InfoRow(
                      label:
                          '${w.rooms} room x ${AppFormatters.nights(w.nights)}',
                      value: AppFormatters.money(roomPrice),
                    ),
                    InfoRow(
                      label: 'Tax & fee',
                      value: AppFormatters.money(tax),
                    ),
                    InfoRow(
                      label: 'Total',
                      value: AppFormatters.money(roomPrice + tax),
                      boldValue: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Gap(0),
        DateSummaryBar(
          checkIn: w.checkIn,
          nights: w.nights,
          rooms: w.rooms,
          attached: true,
        ),
      ],
    );
  }
}
