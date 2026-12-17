import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const faqs = [
    (
      'When can I submit Refund?',
      'Refund can be submitted any time before the '
          'check-in date for rooms marked "Refund & Reschedule".',
    ),
    (
      'How long does a refund take?',
      'The money returns to your card or PayPal '
          'account within 3-7 working days.',
    ),
    (
      'When can I submit Reschedule?',
      'Reschedule can be submitted before the '
          'check-in date. Open Booking Detail > Refund & Reschedule.',
    ),
    (
      'How to reschedule a booking?',
      'Choose "Reschedule", pick a new check-in '
          'date in the calendar and confirm.',
    ),
    (
      'Can I reschedule after check-in?',
      'No. After check-in you can only '
          'check-out early from the booking detail page.',
    ),
    (
      'How to pay for booking?',
      'You can pay with a credit card (Visa, '
          'Mastercard) or a PayPal account at checkout.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(
              title: 'Help Center',
              subtitle: 'Help 24/7 for you',
            ),
            Gap(16.h),
            for (final f in faqs) FaqTile(question: f.$1, answer: f.$2),
            Gap(16.h),
            AppButton(
              text: 'Chat with Customer Care',
              onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ochiladigan savol-javob kartochkasi.
class FaqTile extends StatefulWidget {
  final String question;
  final String answer;

  const FaqTile({super.key, required this.question, required this.answer});

  @override
  State<FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<FaqTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AppCard(
      margin: EdgeInsets.only(bottom: 8.h),
      shadow: false,
      onTap: () => setState(() => _open = !_open),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.question,
                  style: context.textStyles.title2.copyWith(
                    color: colors.greyscale100,
                  ),
                ),
              ),
              Icon(
                _open
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: colors.greyscale75,
              ),
            ],
          ),
          if (_open) ...[
            Gap(12.h),
            Text(
              widget.answer,
              style: context.textStyles.paragraph2.copyWith(
                color: colors.greyscale75,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
