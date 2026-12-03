import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Asset photo clipped to a radius with the kit's dark overlay
/// ("Book - hotel/image": 15% black).
class RoundedImage extends StatelessWidget {
  const RoundedImage(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.radius = const BorderRadius.all(Radius.circular(8)),
    this.overlay = .15,
    this.alignment = Alignment.center,
  });

  final String asset;
  final double? width;
  final double? height;
  final BorderRadius radius;
  final double overlay;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.only(
      topLeft: Radius.circular(radius.topLeft.x.r),
      topRight: Radius.circular(radius.topRight.x.r),
      bottomLeft: Radius.circular(radius.bottomLeft.x.r),
      bottomRight: Radius.circular(radius.bottomRight.x.r),
    );
    return ClipRRect(
      borderRadius: r,
      child: SizedBox(
        width: width?.w,
        height: height?.w,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(asset, fit: BoxFit.cover, alignment: alignment),
            if (overlay > 0) ColoredBox(color: Colors.black.withValues(alpha: overlay)),
          ],
        ),
      ),
    );
  }
}
