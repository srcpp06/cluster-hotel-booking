import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Pill "Tab group" (e.g. Email | Phone).
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: AppColors.greyscale15,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        children: [
          for (var i = 0; i < tabs.length; i++) ...[
            if (i > 0) SizedBox(width: 6.w),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.w),
                  decoration: BoxDecoration(
                    color: i == selectedIndex ? AppColors.greyscale0 : Colors.transparent,
                    borderRadius: BorderRadius.circular(1000.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[i],
                    style: AppTextStyles.title2.copyWith(
                      color: i == selectedIndex ? AppColors.greyscale100 : AppColors.greyscale75,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
