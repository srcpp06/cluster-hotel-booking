import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

/// Animated skeleton block ("Shimmer" component: E5E8F1 → F8F9FD → E5E8F1).
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({super.key, required this.width, required this.height, this.radius = 80});

  const ShimmerBox.circle(double size, {super.key}) : width = size, height = size, radius = 100;

  final double width;
  final double height;
  final double radius;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final t = _c.value * 2 - 1;
        return Container(
          width: widget.width == double.infinity ? null : widget.width.w,
          height: widget.height.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius.r),
            gradient: LinearGradient(
              begin: Alignment(-1 + t, 0),
              end: Alignment(1 + t, 0),
              colors: const [AppColors.shimmerBase, AppColors.shimmerHighlight, AppColors.shimmerBase],
            ),
          ),
        );
      },
    );
  }
}
