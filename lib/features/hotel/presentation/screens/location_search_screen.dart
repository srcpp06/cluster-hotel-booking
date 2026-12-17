import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/repositories/hotel_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LocationSearchScreen extends StatefulWidget {
  const LocationSearchScreen({super.key});

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends State<LocationSearchScreen> {
  final _controller = TextEditingController();
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(String location) {
    context.read<SearchCubit>().setLocation(location);
    Navigator.pop(context);
  }

  /// Demo: GPS o'rniga "yaqin joy" sifatida Sanur tanlanadi.
  Future<void> _nearby() async {
    setState(() => _locating = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted) _select('Sanur, Bali');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final query = _controller.text.trim().toLowerCase();
    final suggestions = context
        .read<HotelRepository>()
        .getLocationSuggestions()
        .where((s) => s.city.toLowerCase().contains(query))
        .toList();
    final recent = context.select((SearchCubit c) => c.state.recentLocations);

    Widget tile(
      IconData icon,
      String title,
      String subtitle, {
      VoidCallback? onTap,
      Widget? trailing,
      bool dark = false,
    }) {
      return Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: AppCard(
          shadow: false,
          padding: EdgeInsets.all(12.r),
          onTap: onTap,
          child: Row(
            children: [
              IconBox(
                icon: icon,
                background: dark ? colors.greyscale100 : null,
                iconColor: dark ? colors.greyscale0 : null,
              ),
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
                    Text(
                      subtitle,
                      style: context.textStyles.paragraph2.copyWith(
                        color: colors.greyscale75,
                      ),
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      );
    }

    Widget label(String t) => Padding(
      padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
      child: Text(
        t,
        style: context.textStyles.paragraph1.copyWith(
          color: colors.greyscale100,
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onSubmitted: (v) {
                if (v.trim().isNotEmpty) _select(v.trim());
              },
              decoration: InputDecoration(
                hintText: 'Search location or city',
                prefixIcon: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.chevron_left_rounded,
                    color: colors.greyscale100,
                  ),
                ),
                suffixIcon: Icon(Icons.search, color: colors.greyscale75),
              ),
            ),
            Gap(12.h),
            tile(
              Icons.my_location,
              _locating ? 'Finding your location...' : 'Nearby location',
              "find out what's around you",
              dark: true,
              onTap: _locating ? null : _nearby,
            ),
            if (recent.isNotEmpty && query.isEmpty) ...[
              label('Recent'),
              for (final r in recent)
                tile(
                  Icons.search,
                  r,
                  'Recent search',
                  onTap: () => _select(r),
                  trailing: IconButton(
                    onPressed: () =>
                        context.read<SearchCubit>().removeRecent(r),
                    icon: Icon(
                      Icons.close,
                      size: 20.r,
                      color: colors.greyscale50,
                    ),
                  ),
                ),
            ],
            label('Suggest'),
            for (final s in suggestions)
              tile(
                Icons.location_on_outlined,
                s.city,
                s.note,
                onTap: () => _select(s.city),
              ),
            if (suggestions.isEmpty && query.isNotEmpty)
              tile(
                Icons.search,
                'Search "${_controller.text.trim()}"',
                'Press to search this location',
                onTap: () => _select(_controller.text.trim()),
              ),
          ],
        ),
      ),
    );
  }
}
