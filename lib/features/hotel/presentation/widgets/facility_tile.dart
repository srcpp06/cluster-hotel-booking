import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Qulayliklar to'ri (2 ustun).
class FacilityGrid extends StatelessWidget {
  final List<Facility> items;
  final bool showIcon;

  const FacilityGrid({super.key, required this.items, this.showIcon = true});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        mainAxisExtent: showIcon ? 72.h : 42.h,
      ),
      itemBuilder: (_, i) => FacilityTile(item: items[i], showIcon: showIcon),
    );
  }
}

class FacilityTile extends StatelessWidget {
  final Facility item;
  final bool showIcon;

  const FacilityTile({super.key, required this.item, this.showIcon = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: context.appColors.greyscale30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showIcon) ...[
            Icon(item.icon, size: 22.r, color: context.appColors.greyscale75),
            Gap(6.h),
          ],
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.paragraph2.copyWith(
              color: context.appColors.greyscale100,
            ),
          ),
        ],
      ),
    );
  }
}
