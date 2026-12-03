import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/hotel.dart';

extension FacilityIcon on Facility {
  String get icon => switch (this) {
    Facility.pool => 'assets/icons/facilities/pool.svg',
    Facility.wifi => 'assets/icons/facilities/wifi.svg',
    Facility.ac => 'assets/icons/facilities/ac.svg',
    Facility.parking => 'assets/icons/facilities/parking.svg',
    Facility.smoking => 'assets/icons/facilities/smoking.svg',
    Facility.tv => 'assets/icons/facilities/tv.svg',
    Facility.shower => 'assets/icons/facilities/shower.svg',
    Facility.refrigerator => 'assets/icons/facilities/refrigerator.svg',
    Facility.kingBed => 'assets/icons/facilities/bed.svg',
    Facility.mineralWater => 'assets/icons/facilities/bottle.svg',
    Facility.waterHeater => 'assets/icons/facilities/water_heater.svg',
    Facility.towel => 'assets/icons/facilities/towel.svg',
    Facility.toothpaste => 'assets/icons/facilities/toothbrush.svg',
    Facility.bathtub => 'assets/icons/facilities/bathtub.svg',
    Facility.sink => 'assets/icons/facilities/sink.svg',
    Facility.tissue => 'assets/icons/facilities/paper_towels.svg',
    Facility.soapShampoo => 'assets/icons/facilities/shampoo.svg',
  };
}

/// Two-column grid of 72px facility tiles (icon + label) or 42px text tiles.
class FacilityGrid extends StatelessWidget {
  const FacilityGrid({super.key, required this.items});

  FacilityGrid.facilities(List<Facility> facilities, {super.key})
    : items = [for (final f in facilities) (icon: f.icon, label: f.label)];

  FacilityGrid.labels(List<String> labels, {super.key}) : items = [for (final l in labels) (icon: null, label: l)];

  final List<({String? icon, String label})> items;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      rows.add(
        Row(
          children: [
            Expanded(child: _Tile(item: items[i])),
            SizedBox(width: 8.w),
            Expanded(child: i + 1 < items.length ? _Tile(item: items[i + 1]) : const SizedBox()),
          ],
        ),
      );
    }
    return Column(
      children: [
        for (final (i, r) in rows.indexed) ...[if (i > 0) SizedBox(height: 8.w), r],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.item});

  final ({String? icon, String label}) item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: (item.icon == null ? 42 : 72).w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyscale30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.icon != null) ...[
            SvgPicture.asset(
              item.icon!,
              width: 24.r,
              height: 24.r,
              colorFilter: const ColorFilter.mode(AppColors.greyscale75, BlendMode.srcIn),
            ),
            SizedBox(height: 6.w),
          ],
          Text(item.label, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale200)),
        ],
      ),
    );
  }
}

/// Check / cross row ("No breakfast", "Refund & Reschedule").
class FeatureLine extends StatelessWidget {
  const FeatureLine({super.key, required this.label, required this.included});

  final String label;
  final bool included;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          included ? AppIcons.check : AppIcons.close,
          width: 20.r,
          height: 20.r,
          colorFilter: const ColorFilter.mode(AppColors.greyscale75, BlendMode.srcIn),
        ),
        SizedBox(width: 6.w),
        Text(label, style: AppTextStyles.paragraph2),
      ],
    );
  }
}
