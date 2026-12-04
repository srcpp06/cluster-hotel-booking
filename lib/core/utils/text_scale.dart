import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension TextScaleX on BuildContext {
  /// Extra height that [designPx] of text needs at the user's font scale
  /// (0 at the default size). For fixed-height horizontal lists.
  double textExtra(double designPx) {
    final h = designPx.sp;
    return MediaQuery.textScalerOf(this).scale(h) - h;
  }
}
