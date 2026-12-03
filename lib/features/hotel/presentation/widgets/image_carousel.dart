import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/rounded_image.dart';

/// "Book - hotel/image" with the slider dots (active 24×8 pill).
class ImageCarousel extends StatefulWidget {
  const ImageCarousel({super.key, required this.images, this.height = 240, this.onTap, this.onPageChanged});

  final List<String> images;
  final double height;
  final VoidCallback? onTap;
  final ValueChanged<int>? onPageChanged;

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final dots = widget.images.length.clamp(0, 5);
    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        height: widget.height.w,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Stack(
            children: [
              PageView.builder(
                itemCount: widget.images.length,
                onPageChanged: (i) {
                  setState(() => _page = i);
                  widget.onPageChanged?.call(i);
                },
                itemBuilder: (_, i) => RoundedImage(widget.images[i], height: widget.height, radius: BorderRadius.zero),
              ),
              Positioned(
                left: 16.w,
                bottom: 16.w,
                child: Row(
                  children: [
                    for (var i = 0; i < dots; i++) ...[
                      if (i > 0) SizedBox(width: 4.w),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: (i == _page % dots ? 24 : 8).w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: i == _page % dots ? AppColors.greyscale0 : AppColors.greyscale50,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
