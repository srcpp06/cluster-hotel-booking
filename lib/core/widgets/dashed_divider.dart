import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key, this.color = AppColors.greyscale30, this.dash = 6, this.gap = 9});

  final Color color;
  final double dash;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(painter: _DashPainter(color, dash, gap)),
    );
  }
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color, this.dash, this.gap);

  final Color color;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += dash + gap) {
      canvas.drawLine(Offset(x, .5), Offset((x + dash).clamp(0, size.width), .5), p);
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color;
}
