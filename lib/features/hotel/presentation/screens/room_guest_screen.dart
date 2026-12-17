import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RoomGuestScreen extends StatefulWidget {
  const RoomGuestScreen({super.key});

  @override
  State<RoomGuestScreen> createState() => _RoomGuestScreenState();
}

class _RoomGuestScreenState extends State<RoomGuestScreen> {
  late final q = context.read<SearchCubit>().state.query;
  late int rooms = q.rooms,
      adults = q.adults,
      children = q.children,
      babies = q.babies;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
          children: [
            const AppHeader(title: 'Room & Guest'),
            Gap(16.h),
            _Counter(
              icon: Icons.house_outlined,
              title: 'Room',
              value: rooms,
              min: 1,
              max: 5,
              onChanged: (v) => setState(() {
                rooms = v;
                if (adults < rooms) {
                  adults = rooms; // har xonaga kamida 1 kattalar
                }
              }),
            ),
            _Counter(
              icon: Icons.face_outlined,
              title: 'Adult(s)',
              subtitle: '>13 years old',
              value: adults,
              min: rooms,
              max: 10,
              onChanged: (v) => setState(() => adults = v),
            ),
            _Counter(
              icon: Icons.child_care_outlined,
              title: 'Children(s)',
              subtitle: '2-12 years old',
              value: children,
              max: 6,
              onChanged: (v) => setState(() => children = v),
            ),
            _Counter(
              icon: Icons.sentiment_satisfied_alt_outlined,
              title: 'Baby(s)',
              subtitle: '0-2 years old',
              value: babies,
              max: 4,
              onChanged: (v) => setState(() => babies = v),
            ),
            Gap(8.h),
            AppButton(
              text: 'Save & Continue',
              onPressed: () {
                context.read<SearchCubit>().setGuests(
                  rooms: rooms,
                  adults: adults,
                  children: children,
                  babies: babies,
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Counter extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  const _Counter({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    this.min = 0,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AppCard(
      margin: EdgeInsets.only(bottom: 8.h),
      shadow: false,
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          IconBox(icon: icon),
          Gap(16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textStyles.paragraph1.copyWith(
                    color: colors.greyscale100,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            onPressed: value > min ? () => onChanged(value - 1) : null,
            icon: Icon(
              Icons.remove,
              color: value > min ? colors.greyscale100 : colors.greyscale50,
            ),
          ),
          SizedBox(
            width: 24.w,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: context.textStyles.paragraph1.copyWith(
                color: colors.greyscale100,
              ),
            ),
          ),
          AppIconButton(
            icon: Icons.add,
            size: 34.r,
            onTap: value < max ? () => onChanged(value + 1) : null,
            color: value < max ? null : colors.greyscale50,
          ),
        ],
      ),
    );
  }
}
