import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../domain/entities/search_query.dart';

/// Top bar with the grey "Sat, 10 Oct 2025 · 1 Night • 1 Room ›" strip
/// tucked under it (97px; the strip overlaps the bar by 20).
class StaySummaryHeader extends StatelessWidget {
  const StaySummaryHeader({
    super.key,
    required this.title,
    required this.query,
    this.actions = const [],
    this.onEdit,
    this.onBack,
  });

  final String title;
  final SearchQuery query;
  final List<Widget> actions;
  final VoidCallback? onEdit;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final grey = AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75);
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 36.w),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onEdit,
            child: Container(
              constraints: BoxConstraints(minHeight: 61.w),
              padding: EdgeInsets.fromLTRB(16.w, 28.w, 16.w, 12.w),
              decoration: BoxDecoration(
                color: AppColors.greyscale5,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
              ),
              foregroundDecoration: BoxDecoration(
                border: Border.all(color: AppColors.greyscale30, width: .5),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(Fmt.date(query.checkIn), style: AppTextStyles.title2)),
                  SizedBox(width: 4.w),
                  Text(Fmt.nights(query.nights), style: grey),
                  SizedBox(width: 4.w),
                  Text('•', style: grey),
                  SizedBox(width: 4.w),
                  Text(Fmt.rooms(query.rooms), style: grey),
                  SizedBox(width: 4.w),
                  const AppIcon(AppIcons.chevronRight, size: 20),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: PageTopBar(title: title, actions: actions, onBack: onBack),
        ),
      ],
    );
  }
}
