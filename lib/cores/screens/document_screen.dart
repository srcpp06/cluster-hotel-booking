import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

enum DocumentType { terms, privacy }

/// Terms & Conditions va Privacy Policy matnlari.
class DocumentScreen extends StatelessWidget {
  final DocumentType type;

  const DocumentScreen({super.key, required this.type});

  static const _terms = [
    (
      '1. Booking',
      'A reservation is confirmed only after full payment. The '
          'confirmation is sent to the email you provided at checkout.',
    ),
    (
      '2. Check-in & Check-out',
      'Standard check-in time is 14:00 – 23:59 and '
          'check-out is at 12:00 local time. A valid ID card is required.',
    ),
    (
      '3. Refund & Reschedule',
      'Refund and reschedule are available only for '
          'rooms marked "Refund & Reschedule". Requests must be submitted '
          'before the check-in date.',
    ),
    (
      '4. Responsibility',
      'Guests are responsible for any damage to the '
          'property caused during their stay.',
    ),
  ];

  static const _privacy = [
    (
      '1. Data we collect',
      'Name, email, phone number and payment details '
          'needed to complete your reservation.',
    ),
    (
      '2. How we use data',
      'Your data is used only for booking, customer '
          'support and important account notifications.',
    ),
    (
      '3. Sharing',
      'We share the guest name and contact with the hotel you '
          'booked. We never sell your personal data.',
    ),
    (
      '4. Your rights',
      'You can edit your profile or delete your account at '
          'any time from the Profile page.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isTerms = type == DocumentType.terms;
    final items = isTerms ? _terms : _privacy;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(
                title: isTerms ? 'Terms & Conditions' : 'Privacy Policy',
                subtitle: 'Updated at 01 May 2025',
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                itemCount: items.length,
                separatorBuilder: (_, _) => Gap(20.h),
                itemBuilder: (_, i) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      items[i].$1,
                      style: context.textStyles.title2.copyWith(
                        color: context.appColors.greyscale100,
                      ),
                    ),
                    Gap(8.h),
                    Text(
                      items[i].$2,
                      style: context.textStyles.paragraph1.copyWith(
                        height: 1.5,
                        color: context.appColors.greyscale100,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
