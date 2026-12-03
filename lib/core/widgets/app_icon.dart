import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

/// Renders one of the Figma "Icon Interface" SVGs ([AppIcons]).
class AppIcon extends StatelessWidget {
  const AppIcon(this.asset, {super.key, this.size = 24, this.color = AppColors.greyscale100});

  /// Keeps the SVG's own colours (brand marks, logo).
  const AppIcon.original(this.asset, {super.key, this.size = 24}) : color = null;

  final String asset;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // Centered so tight parent constraints never stretch the glyph.
    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: SvgPicture.asset(
        asset,
        width: size.r,
        height: size.r,
        colorFilter: color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
      ),
    );
  }
}
