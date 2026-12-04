import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../cubit/search_cubit.dart';
import '../widgets/counter_button.dart';

/// "Book - home/search/guest-room": room / adult / children / baby steppers.
class GuestRoomPage extends StatefulWidget {
  const GuestRoomPage({super.key});

  @override
  State<GuestRoomPage> createState() => _GuestRoomPageState();
}

class _GuestRoomPageState extends State<GuestRoomPage> {
  late final q = context.read<SearchCubit>().state;
  late int _rooms = q.rooms, _adults = q.adults, _children = q.children, _babies = q.babies;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.w),
          children: [
            const PageTopBar(title: 'Room & Guest'),
            SizedBox(height: 12.w),
            _Row(
              icon: AppIcons.home,
              iconSize: 24,
              title: 'Room',
              value: _rooms,
              min: 1,
              max: 8,
              onChanged: (v) => setState(() => _rooms = v),
            ),
            SizedBox(height: 8.w),
            _Row(
              icon: AppIcons.adult,
              title: 'Adult(s)',
              subtitle: '>13 years old',
              value: _adults,
              min: 1,
              max: 16,
              onChanged: (v) => setState(() => _adults = v),
            ),
            SizedBox(height: 8.w),
            _Row(
              icon: AppIcons.children,
              title: 'Children(s)',
              subtitle: '2-12 years old',
              value: _children,
              max: 8,
              onChanged: (v) => setState(() => _children = v),
            ),
            SizedBox(height: 8.w),
            _Row(
              icon: AppIcons.baby,
              title: 'Baby(s)',
              subtitle: '0-2 years old',
              value: _babies,
              max: 4,
              onChanged: (v) => setState(() => _babies = v),
            ),
            SizedBox(height: 12.w),
            AppButton(
              label: 'Save & Continue',
              onPressed: () {
                context.read<SearchCubit>().setGuests(
                  rooms: _rooms,
                  adults: _adults,
                  children: _children,
                  babies: _babies,
                );
                context.pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.min = 0,
    this.max = 10,
    this.iconSize = 20,
  });

  final String icon;
  final String title;
  final String? subtitle;
  final int value;
  final int min;
  final int max;
  final double iconSize;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 67.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyscale30, width: .5),
        boxShadow: AppShadows.small,
      ),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(color: AppColors.greyscale15, borderRadius: BorderRadius.circular(8.r)),
            child: AppIcon(icon, size: iconSize, color: AppColors.greyscale75),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.paragraph1),
                if (subtitle != null)
                  Text(subtitle!, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75)),
              ],
            ),
          ),
          SizedBox(width: 16.w),
          CounterButton(icon: AppIcons.minus, outlined: false, onTap: value > min ? () => onChanged(value - 1) : null),
          SizedBox(
            width: 56.w,
            child: Text('$value', textAlign: TextAlign.center, style: AppTextStyles.paragraph1),
          ),
          CounterButton(icon: AppIcons.add, onTap: value < max ? () => onChanged(value + 1) : null),
        ],
      ),
    );
  }
}
