import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/list_tile_card.dart';
import '../../domain/entities/destination.dart';
import '../cubit/location_search_cubit.dart';
import '../cubit/search_cubit.dart';

/// "Book - home/search/location": recent + suggested places, live location
/// and keyword search with highlighted matches.
class LocationSearchPage extends StatefulWidget {
  const LocationSearchPage({super.key});

  @override
  State<LocationSearchPage> createState() => _LocationSearchPageState();
}

class _LocationSearchPageState extends State<LocationSearchPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _choose(Destination d) async {
    final cubit = context.read<LocationSearchCubit>();
    context.read<SearchCubit>().setDestination(d);
    await cubit.select(d);
    if (mounted) context.pop(d);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<LocationSearchCubit, LocationSearchState>(
          builder: (context, s) {
            final cubit = context.read<LocationSearchCubit>();
            return ListView(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.w),
              children: [
                AppTextField(
                  controller: _controller,
                  hintText: 'Search location or city',
                  onChanged: cubit.keywordChanged,
                  textInputAction: TextInputAction.search,
                  prefix: GestureDetector(onTap: () => context.pop(), child: const AppIcon(AppIcons.chevronLeft)),
                  suffix: s.isSearching
                      ? GestureDetector(
                          onTap: () {
                            _controller.clear();
                            cubit.keywordChanged('');
                          },
                          child: const AppIcon(AppIcons.close, color: AppColors.greyscale75),
                        )
                      : const AppIcon(AppIcons.search, color: AppColors.greyscale75),
                ),
                SizedBox(height: 12.w),
                if (s.isSearching)
                  ..._section('Search result', [
                    for (final d in s.suggestions)
                      ListTileCard(
                        icon: AppIcons.location,
                        title: d.label,
                        titleSpan: _highlight(d.label, s.keyword),
                        onTap: () => _choose(d),
                      ),
                  ])
                else ...[
                  if (s.nearby == null)
                    ListTileCard(
                      icon: AppIcons.liveLocation,
                      iconBackground: AppColors.greyscale100,
                      iconColor: AppColors.greyscale0,
                      title: 'Nearby location',
                      subtitle: "find out what's around you",
                      onTap: s.locating ? null : cubit.useCurrentLocation,
                    )
                  else
                    ListTileCard(
                      icon: AppIcons.liveLocation,
                      iconBackground: AppColors.primary75,
                      iconColor: AppColors.greyscale0,
                      title: s.nearby!.label,
                      titleSpan: TextSpan(
                        text: s.nearby!.label,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: "find out what's around you",
                      onTap: () => _choose(s.nearby!),
                    ),
                  SizedBox(height: 12.w),
                  if (s.nearby == null && s.recent.isNotEmpty) ...[
                    ..._section('Recent', [
                      for (final d in s.recent)
                        ListTileCard(
                          icon: AppIcons.search,
                          title: d.label,
                          subtitle: d.description,
                          onTap: () => _choose(d),
                          trailing: GestureDetector(
                            onTap: () => cubit.removeRecent(d),
                            child: const AppIcon(AppIcons.close, color: AppColors.greyscale50),
                          ),
                        ),
                    ]),
                    SizedBox(height: 12.w),
                  ],
                  ..._section(s.nearby == null ? 'Suggest' : 'Nearby', [
                    for (final d in s.suggestions)
                      ListTileCard(
                        icon: AppIcons.location,
                        title: d.label,
                        subtitle: d.description,
                        onTap: () => _choose(d),
                      ),
                  ]),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _section(String title, List<Widget> items) => [
    Text(title, style: AppTextStyles.paragraph1),
    SizedBox(height: 12.w),
    for (var i = 0; i < items.length; i++) ...[if (i > 0) SizedBox(height: 8.w), items[i]],
  ];

  /// Bolds the part of [text] that matches [keyword] (case-insensitive).
  InlineSpan _highlight(String text, String keyword) {
    final k = keyword.trim().toLowerCase();
    final i = text.toLowerCase().indexOf(k);
    if (k.isEmpty || i < 0) return TextSpan(text: text);
    const bold = TextStyle(fontWeight: FontWeight.w600, color: AppColors.greyscale150);
    return TextSpan(
      children: [
        TextSpan(text: text.substring(0, i)),
        TextSpan(text: text.substring(i, i + k.length), style: bold),
        TextSpan(text: text.substring(i + k.length)),
      ],
    );
  }
}
