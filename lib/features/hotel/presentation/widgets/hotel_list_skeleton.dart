import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/shimmer.dart';

/// "Book - hotel/list/loading" card placeholders.
class HotelListSkeleton extends StatelessWidget {
  const HotelListSkeleton({super.key, this.count = 2});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) SizedBox(height: 16.w),
          const ShimmerBox(width: double.infinity, height: 160, radius: 16),
          SizedBox(height: 12.w),
          Row(children: [const ShimmerBox(width: 140, height: 24), const Spacer(), const ShimmerBox.circle(24)]),
          SizedBox(height: 4.w),
          Row(
            children: [
              const ShimmerBox(width: 90, height: 24),
              const Spacer(),
              const ShimmerBox(width: 80, height: 24),
            ],
          ),
        ],
      ],
    );
  }
}
