import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/shimmer.dart';

/// "Book - home/search/loading".
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    Widget card({required Widget child, EdgeInsets? padding}) => Container(
      padding: padding ?? EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyscale30, width: .5),
        boxShadow: AppShadows.small,
      ),
      child: child,
    );
    Widget input({double? width, bool icon = true, double text = 109}) => Container(
      width: width?.w,
      height: 48.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale5,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.greyscale30),
      ),
      child: Row(
        children: [
          if (icon) ...[const ShimmerBox.circle(24), SizedBox(width: 10.w)],
          ShimmerBox(width: text, height: 16),
        ],
      ),
    );

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(bottom: 24.w),
      children: [
        SizedBox(
          height: 477.w,
          child: Stack(
            children: [
              Positioned(
                top: 49.w,
                left: 0,
                right: 0,
                height: 200.w,
                child: ColoredBox(
                  color: AppColors.skeletonCover,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(24.w, 73.w, 0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ShimmerBox(width: 200, height: 24),
                        SizedBox(height: 12.w),
                        const ShimmerBox(width: 109, height: 16),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 24.w,
                right: 24.w,
                child: card(
                  child: Row(
                    children: [
                      const ShimmerBox.circle(40),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ShimmerBox(width: 109, height: 16),
                          SizedBox(height: 4.w),
                          const ShimmerBox(width: 120, height: 21),
                        ],
                      ),
                      const Spacer(),
                      const ShimmerBox(width: 40, height: 40, radius: 8),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 221.w,
                left: 24.w,
                right: 24.w,
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.greyscale0,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: AppShadows.medium,
                  ),
                  child: Column(
                    children: [
                      input(),
                      SizedBox(height: 8.w),
                      Row(
                        children: [
                          Expanded(child: input()),
                          SizedBox(width: 8.w),
                          input(width: 100, icon: false, text: 60),
                        ],
                      ),
                      SizedBox(height: 8.w),
                      input(),
                      SizedBox(height: 16.w),
                      const ShimmerBox(width: double.infinity, height: 48, radius: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.w),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: const Align(alignment: Alignment.centerLeft, child: ShimmerBox(width: 109, height: 16)),
        ),
        SizedBox(height: 16.w),
        SizedBox(
          height: 92.w,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            children: [
              for (var i = 0; i < 2; i++) ...[
                if (i > 0) SizedBox(width: 12.w),
                SizedBox(
                  width: 280.w,
                  child: card(
                    child: Row(
                      children: [
                        const ShimmerBox(width: 60, height: 60, radius: 8),
                        SizedBox(width: 16.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const ShimmerBox(width: 109, height: 16),
                            SizedBox(height: 8.w),
                            const ShimmerBox(width: 80, height: 16),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
