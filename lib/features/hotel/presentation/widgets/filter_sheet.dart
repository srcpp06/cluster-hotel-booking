import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// "Filter & Sort" oynasi. Natija sifatida yangi [HotelFilter] qaytaradi.
class FilterSheet extends StatefulWidget {
  final HotelFilter initial;

  const FilterSheet({super.key, required this.initial});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late HotelFilter _f = widget.initial;
  late final _min = TextEditingController(text: _f.minPrice.toStringAsFixed(0));
  late final _max = TextEditingController(text: _f.maxPrice.toStringAsFixed(0));

  static const _popular = [
    ('<\$100', 0.0, 100.0),
    ('<\$500', 0.0, 500.0),
    ('<\$1000', 0.0, 1000.0),
    ('>\$1000', 1000.0, 99999.0),
  ];

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  void _setPrice(double min, double max) {
    _min.text = min.toStringAsFixed(0);
    _max.text = max.toStringAsFixed(0);
    setState(() => _f = _f.copyWith(minPrice: min, maxPrice: max));
  }

  Widget _chip(String text, bool selected, VoidCallback onTap, {Widget? top}) {
    final colors = context.appColors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: top != null ? 60.h : 38.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? colors.primary0 : colors.greyscale05,
            borderRadius: BorderRadius.circular(top != null ? 12.r : 100.r),
            border: Border.all(
              color: selected ? colors.primary90 : colors.greyscale30,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ?top,
              Text(
                text,
                style: context.textStyles.paragraph1.copyWith(
                  color: colors.greyscale100,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
    child: Text(
      text,
      style: context.textStyles.paragraph1.copyWith(
        color: context.appColors.greyscale100,
      ),
    ),
  );

  Widget _priceField(TextEditingController c, bool isMin) => Expanded(
    child: TextField(
      controller: c,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: const InputDecoration(prefixText: '\$'),
      onChanged: (v) {
        final value = double.tryParse(v) ?? (isMin ? 0 : 99999);
        setState(
          () => _f = isMin
              ? _f.copyWith(minPrice: value)
              : _f.copyWith(maxPrice: value),
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Filter & Sort',
                  style: context.textStyles.title1.copyWith(
                    color: colors.greyscale100,
                  ),
                ),
              ),
              AppIconButton(
                icon: Icons.close,
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: colors.greyscale30),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _label('Star Hotel'),
                Row(
                  spacing: 6.w,
                  children: [
                    for (var s = 1; s <= 5; s++)
                      _chip(
                        '$s',
                        _f.stars.contains(s),
                        () => setState(() {
                          final stars = {..._f.stars};
                          stars.contains(s) ? stars.remove(s) : stars.add(s);
                          _f = _f.copyWith(stars: stars);
                        }),
                        top: Icon(
                          Icons.star_rounded,
                          size: 20.r,
                          color: colors.warning90,
                        ),
                      ),
                  ],
                ),
                _label('Rating hotel'),
                Row(
                  spacing: 6.w,
                  children: [
                    for (final r in [4.5, 4.0, 3.0])
                      _chip(
                        '${r == 4.5 ? '4.5' : r.toStringAsFixed(0)}+',
                        _f.minRating == r,
                        () => setState(
                          () => _f = _f.copyWith(
                            minRating: () => _f.minRating == r ? null : r,
                          ),
                        ),
                      ),
                  ],
                ),
                _label('Price'),
                Row(
                  spacing: 12.w,
                  children: [_priceField(_min, true), _priceField(_max, false)],
                ),
                _label('Popular price'),
                for (var row = 0; row < 2; row++)
                  Padding(
                    padding: EdgeInsets.only(bottom: 6.h),
                    child: Row(
                      spacing: 6.w,
                      children: [
                        for (final p in _popular.skip(row * 2).take(2))
                          _chip(
                            p.$1,
                            _f.minPrice == p.$2 && _f.maxPrice == p.$3,
                            () => _setPrice(p.$2, p.$3),
                          ),
                      ],
                    ),
                  ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Refund Reschedule',
                        style: context.textStyles.paragraph1.copyWith(
                          color: colors.greyscale100,
                        ),
                      ),
                    ),
                    Switch(
                      value: _f.refundOnly,
                      activeTrackColor: colors.primary90,
                      onChanged: (v) =>
                          setState(() => _f = _f.copyWith(refundOnly: v)),
                    ),
                  ],
                ),
                Gap(8.h),
              ],
            ),
          ),
        ),
        Divider(height: 1, color: colors.greyscale30),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Row(
            spacing: 12.w,
            children: [
              Expanded(
                child: AppButton.outline(
                  text: 'Reset',
                  onPressed: () => Navigator.pop(context, const HotelFilter()),
                ),
              ),
              Expanded(
                child: AppButton(
                  text: 'Apply',
                  onPressed: () => Navigator.pop(context, _f),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
