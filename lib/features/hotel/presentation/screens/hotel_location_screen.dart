import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HotelLocationScreen extends StatelessWidget {
  final Hotel hotel;

  const HotelLocationScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, c) => Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 3,
                child: Image.asset('assets/images/map.jpg', fit: BoxFit.cover),
              ),
            ),
            Positioned(
              left: c.maxWidth / 2 - 20.r,
              top: c.maxHeight / 2 - 40.r,
              child: Icon(Icons.location_on, size: 40.r, color: colors.accent),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 16.h),
                child: Column(
                  children: [
                    AppHeader(title: 'Location', subtitle: hotel.name),
                    const Spacer(),
                    AppCard(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hotel.name,
                                  style: context.textStyles.title1.copyWith(
                                    color: colors.greyscale100,
                                  ),
                                ),
                                Gap(4.h),
                                Text(
                                  hotel.address,
                                  style: context.textStyles.paragraph2.copyWith(
                                    color: colors.greyscale75,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy address',
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: hotel.address),
                              );
                              showAppSnack(context, 'Address copied');
                            },
                            icon: Icon(
                              Icons.copy_rounded,
                              color: colors.greyscale75,
                            ),
                          ),
                        ],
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
