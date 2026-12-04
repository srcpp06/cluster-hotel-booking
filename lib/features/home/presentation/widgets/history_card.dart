import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/rounded_image.dart';
import '../../../hotel/domain/entities/hotel.dart';

/// 280×92 "Search history" card.
class HistoryCard extends StatelessWidget {
  const HistoryCard({super.key, required this.hotel, required this.onTap});

  final Hotel hotel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280.w,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: AppShadows.xSmall,
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.greyscale15),
        ),
        child: Row(
          children: [
            RoundedImage(hotel.cover, width: 60, height: 60),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.title1),
                  SizedBox(height: 4.w),
                  Text(
                    hotel.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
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
