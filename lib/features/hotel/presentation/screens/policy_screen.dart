import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PolicyScreen extends StatelessWidget {
  final Hotel hotel;

  const PolicyScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(
                title: 'Accommodation policy',
                subtitle: hotel.name,
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                children: const [PolicyContent()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mehmonxona qoidalari matni (detail sahifada qisqa, alohida sahifada to'liq).
class PolicyContent extends StatelessWidget {
  final int? limit;

  const PolicyContent({super.key, this.limit});

  static const items = [
    (
      'Required documents',
      'Upon check-in, you are required to bring ID Card. '
          'The required documents can be in the form of soft copy.',
    ),
    (
      'Minimum age policy',
      'Minimum age to check-in is 16. Minor guests must '
          'be accompanied by adults upon check-in.',
    ),
    ('Breakfast', 'Breakfast is available from 06:00 - 10:00 local time.'),
    ('Deposit', 'Guests no need to pay a deposit at check-in.'),
    ('Smoking', 'Smoking is allowed only in the designated smoking area.'),
    ('Alcohol', 'No alcohol drinks allowed.'),
    ('Pets', 'Pets are not allowed.'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final list = limit == null ? items : items.take(limit!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Accommodation policy'),
        Gap(12.h),
        AppCard(
          shadow: false,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Check-in',
                      style: context.textStyles.paragraph2.copyWith(
                        color: colors.greyscale75,
                      ),
                    ),
                    Text(
                      '14:00-23:59',
                      style: context.textStyles.title2.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Check-out',
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                  Text(
                    '12:00',
                    style: context.textStyles.title2.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        for (final item in list) ...[
          Gap(16.h),
          Text(
            item.$1,
            style: context.textStyles.paragraph1.copyWith(
              color: colors.greyscale100,
            ),
          ),
          Gap(4.h),
          Text(
            item.$2,
            style: context.textStyles.paragraph2.copyWith(
              color: colors.greyscale75,
            ),
          ),
        ],
        if (limit != null) ...[Gap(12.h), const LinkText('Read all policy')],
      ],
    );
  }
}
