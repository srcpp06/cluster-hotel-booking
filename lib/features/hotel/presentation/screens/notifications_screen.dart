import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _items = [
    (
      Icons.local_offer_outlined,
      'Weekend deal 20% off',
      'Book any hotel in Bali this weekend and save 20%.',
      '2h ago',
    ),
    (
      Icons.event_available_outlined,
      'Check-in reminder',
      'Your stay at Sanur Resort starts soon. Check-in from 14:00.',
      '1d ago',
    ),
    (
      Icons.verified_user_outlined,
      'Account secured',
      'Your account was verified with OTP successfully.',
      '3d ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: const AppHeader(title: 'Notifications'),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                itemCount: _items.length,
                separatorBuilder: (_, _) => Gap(8.h),
                itemBuilder: (_, i) {
                  final n = _items[i];
                  return AppCard(
                    shadow: false,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconBox(icon: n.$1),
                        Gap(12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n.$2,
                                style: context.textStyles.title2.copyWith(
                                  color: colors.greyscale100,
                                ),
                              ),
                              Gap(2.h),
                              Text(
                                n.$3,
                                style: context.textStyles.paragraph2.copyWith(
                                  color: colors.greyscale75,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          n.$4,
                          style: context.textStyles.paragraph2.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
