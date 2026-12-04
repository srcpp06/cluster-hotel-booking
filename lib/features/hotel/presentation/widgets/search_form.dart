import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../domain/entities/search_query.dart';

/// Joined location / date + nights / guests inputs ("Home - search v1")
/// followed by the Search button. Used on Home and in the "Booking" sheet.
class SearchForm extends StatelessWidget {
  const SearchForm({
    super.key,
    required this.query,
    required this.onLocation,
    required this.onDate,
    required this.onNights,
    required this.onGuests,
    required this.onSearch,
  });

  final SearchQuery query;
  final VoidCallback onLocation;
  final VoidCallback onDate;
  final VoidCallback onNights;
  final VoidCallback onGuests;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final q = query;
    final r = Radius.circular(10.r);
    return Column(
      children: [
        _Field(
          icon: AppIcons.location,
          text: q.destination?.label ?? 'Choose location or city',
          placeholder: q.destination == null,
          radius: BorderRadius.only(topLeft: r, topRight: r),
          onTap: onLocation,
        ),
        Row(
          children: [
            Expanded(
              child: _Field(icon: AppIcons.calendar, text: Fmt.date(q.checkIn), onTap: onDate),
            ),
            SizedBox(
              width: 100.w,
              child: _Field(text: '${q.nights} Night(s)', onTap: onNights),
            ),
          ],
        ),
        _Field(
          icon: AppIcons.user,
          text: '${Fmt.rooms(q.rooms)}, ${q.adults} Adult, ${q.children} Children',
          radius: BorderRadius.only(bottomLeft: r, bottomRight: r),
          onTap: onGuests,
        ),
        SizedBox(height: 16.w),
        AppButton(label: 'Search', onPressed: onSearch),
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.text,
    required this.onTap,
    this.icon,
    this.placeholder = false,
    this.radius = BorderRadius.zero,
  });

  final String? icon;
  final String text;
  final bool placeholder;
  final BorderRadius radius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: 48.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.greyscale5,
          borderRadius: radius,
          border: Border.all(color: AppColors.greyscale30),
        ),
        child: Row(
          children: [
            if (icon != null) ...[AppIcon(icon!, color: AppColors.greyscale75), SizedBox(width: 10.w)],
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.paragraph1.copyWith(
                  color: placeholder ? AppColors.greyscale75 : AppColors.greyscale100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
