import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// "Email | Phone", "Credit Card | PayPal" kabi ikki (yoki ko'p) bo'limli tab.
class SegmentedTabs extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SegmentedTabs({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 49.h,
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: context.appColors.greyscale15,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == selectedIndex
                        ? context.appColors.greyscale0
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Text(
                    items[i],
                    style: context.textStyles.title2.copyWith(
                      color: i == selectedIndex
                          ? context.appColors.greyscale100
                          : context.appColors.greyscale75,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
