import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/rounded_image.dart';
import '../../domain/entities/hotel.dart';

/// White 16-radius section card (F4F4F4 hairline, medium shadow).
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(16.r);
    return Container(
      padding: padding ?? EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: AppColors.greyscale0, borderRadius: r, boxShadow: AppShadows.medium),
      foregroundDecoration: BoxDecoration(
        borderRadius: r,
        border: Border.all(color: AppColors.greyscale15),
      ),
      child: child,
    );
  }
}

class LocationSection extends StatelessWidget {
  const LocationSection({super.key, required this.hotel, required this.onViewMap});

  final Hotel hotel;
  final VoidCallback onViewMap;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${hotel.region}, ${hotel.country}', style: AppTextStyles.title1),
                SizedBox(height: 4.w),
                Text(hotel.address, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75)),
                SizedBox(height: 12.w),
                AppButton.secondary(
                  label: 'View on Map',
                  expand: false,
                  onPressed: onViewMap,
                  labelStyle: AppTextStyles.label,
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: onViewMap,
            child: RoundedImage(
              AppAssets.map,
              width: 80,
              height: 80,
              overlay: 0,
              radius: const BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }
}

extension PlaceCategoryColor on PlaceCategory {
  Color get color => switch (this) {
    PlaceCategory.restaurant => const Color(0xFFFFB700),
    PlaceCategory.landmark => const Color(0xFF8A38F5),
    PlaceCategory.entertainment => AppColors.accent,
    PlaceCategory.beach => AppColors.info,
    PlaceCategory.shopping => AppColors.primary75,
  };
}

class NearbyTile extends StatelessWidget {
  const NearbyTile({super.key, required this.place});

  final NearbyPlace place;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(color: place.type.color, borderRadius: BorderRadius.circular(8.r)),
          child: const AppIcon(AppIcons.location, color: AppColors.greyscale0),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(place.name, style: AppTextStyles.paragraph1),
              SizedBox(height: 4.w),
              Row(
                children: [
                  Expanded(
                    child: Text(place.category, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75)),
                  ),
                  SizedBox(width: 4.w),
                  Text(place.distance, style: AppTextStyles.paragraph2),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

const _distanceNote = 'Distances shown are based on straight line distances. Actual travel distances may vary.';

class NearbySection extends StatelessWidget {
  const NearbySection({super.key, required this.places, this.onViewMore, this.map = false});

  final List<NearbyPlace> places;
  final VoidCallback? onViewMore;

  /// Nearby page: shows the area map above the list.
  final bool map;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (map) ...[
            RoundedImage(AppAssets.map, height: 380, overlay: 0, radius: const BorderRadius.all(Radius.circular(12))),
            SizedBox(height: 16.w),
          ] else ...[
            Text('Cool place nearby', style: AppTextStyles.title1),
            SizedBox(height: 4.w),
          ],
          Text(_distanceNote, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75)),
          for (final p in places) ...[SizedBox(height: 16.w), NearbyTile(place: p)],
          if (onViewMore != null) ...[
            SizedBox(height: 16.w),
            AppButton.secondary(label: 'View more', onPressed: onViewMore, labelStyle: AppTextStyles.label),
          ],
        ],
      ),
    );
  }
}

class PolicySection extends StatelessWidget {
  const PolicySection({super.key, required this.hotel});

  final Hotel hotel;

  @override
  Widget build(BuildContext context) {
    final grey = AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75);
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Accommodation policy', style: AppTextStyles.title1),
          SizedBox(height: 16.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
            decoration: BoxDecoration(
              color: AppColors.greyscale0,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: AppShadows.xSmall,
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.greyscale30, width: .5),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Check-in', style: grey),
                      SizedBox(height: 4.w),
                      Text(hotel.checkIn, style: AppTextStyles.title2),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Check-out', style: grey),
                    SizedBox(height: 4.w),
                    Text(hotel.checkOut, style: AppTextStyles.title2),
                  ],
                ),
              ],
            ),
          ),
          for (final p in hotel.policies) ...[
            SizedBox(height: 16.w),
            Text(p.title, style: AppTextStyles.paragraph1),
            SizedBox(height: 4.w),
            Text(p.description, style: grey),
          ],
        ],
      ),
    );
  }
}

/// "bottom bar": 72px white footer with a primary action (+ optional icon).
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.label, required this.onPressed, this.trailing});

  final String label;
  final VoidCallback? onPressed;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.greyscale0,
        border: Border(top: BorderSide(color: AppColors.greyscale30)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 12.w, 24.w, 12.w + MediaQuery.paddingOf(context).bottom),
      child: Row(
        children: [
          Expanded(
            child: AppButton(label: label, onPressed: onPressed),
          ),
          if (trailing != null) ...[SizedBox(width: 12.w), trailing!],
        ],
      ),
    );
  }
}
