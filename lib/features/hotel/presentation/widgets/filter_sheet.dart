import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/sheet_card.dart';
import '../../domain/entities/hotel_filter.dart';

Future<HotelFilter?> showFilterSheet(BuildContext context, HotelFilter initial) =>
    showAppBottomSheet<HotelFilter>(context, plain: true, builder: (_) => _FilterSheet(initial: initial));

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.initial});

  final HotelFilter initial;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late HotelFilter _f = widget.initial;
  late final _min = TextEditingController(text: '\$${_f.minPrice}');
  late final _max = TextEditingController(text: '\$${_f.maxPrice}');

  static const _popular = [('<\$100', 0, 100), ('<\$500', 0, 500), ('<\$1000', 0, 1000), ('>\$1000', 1000, 99999)];

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  int _parse(String v, int fallback) => int.tryParse(v.replaceAll(RegExp(r'[^0-9]'), '')) ?? fallback;

  void _setRange(int min, int max) => setState(() {
    _f = _f.copyWith(minPrice: min, maxPrice: max);
    _min.text = '\$$min';
    _max.text = '\$$max';
  });

  @override
  Widget build(BuildContext context) {
    Widget label(String t) => Padding(
      padding: EdgeInsets.only(bottom: 4.w),
      child: Text(t, style: AppTextStyles.paragraph1),
    );
    return SheetCard(
      title: 'Filter & Sort',
      footer: Row(
        children: [
          Expanded(
            child: AppButton.secondary(label: 'Reset', onPressed: () => Navigator.of(context).pop(const HotelFilter())),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: AppButton(label: 'Apply', onPressed: () => Navigator.of(context).pop(_f)),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          label('Star Hotel'),
          Row(
            children: [
              for (var s = 1; s <= 5; s++) ...[
                if (s > 1) SizedBox(width: 4.w),
                Expanded(
                  child: _Choice(
                    selected: _f.stars.contains(s),
                    radius: 16,
                    height: 61,
                    onTap: () => setState(() {
                      final set = {..._f.stars};
                      set.contains(s) ? set.remove(s) : set.add(s);
                      _f = _f.copyWith(stars: set);
                    }),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppIcon(AppIcons.starSolid, size: 20, color: AppColors.star),
                        SizedBox(height: 4.w),
                        Text('$s', style: AppTextStyles.title2),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 16.w),
          label('Rating hotel'),
          Row(
            children: [
              for (final (i, r) in const [4.5, 4.0, 3.0].indexed) ...[
                if (i > 0) SizedBox(width: 4.w),
                Expanded(
                  child: _Choice(
                    selected: _f.minRating == r,
                    onTap: () => setState(() => _f = _f.copyWith(minRating: () => _f.minRating == r ? null : r)),
                    child: Text('${r == 4.5 ? '4.5' : r.toInt()}+', style: AppTextStyles.title2),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 16.w),
          label('Price'),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _min,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\$0-9]'))],
                  onChanged: (v) => _f = _f.copyWith(minPrice: _parse(v, 0)),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: AppTextField(
                  controller: _max,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\$0-9]'))],
                  onChanged: (v) => _f = _f.copyWith(maxPrice: _parse(v, 99999)),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.w),
          label('Popular price'),
          for (var row = 0; row < 2; row++) ...[
            if (row > 0) SizedBox(height: 4.w),
            Row(
              children: [
                for (var col = 0; col < 2; col++) ...[
                  if (col > 0) SizedBox(width: 4.w),
                  Expanded(
                    child: () {
                      final (text, min, max) = _popular[row * 2 + col];
                      return _Choice(
                        selected: _f.minPrice == min && _f.maxPrice == max,
                        onTap: () => _setRange(min, max),
                        child: Text(text, style: AppTextStyles.paragraph1),
                      );
                    }(),
                  ),
                ],
              ],
            ),
          ],
          SizedBox(height: 16.w),
          Row(
            children: [
              Expanded(child: Text('Refund Reschedule', style: AppTextStyles.paragraph1)),
              AppToggle(
                value: _f.refundable,
                onChanged: (v) => setState(() => _f = _f.copyWith(refundable: v)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.selected,
    required this.onTap,
    required this.child,
    this.radius = 1000,
    this.height = 37,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final double radius;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: height.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary0 : AppColors.greyscale5,
          borderRadius: BorderRadius.circular(radius.r),
          border: Border.all(color: selected ? AppColors.primary75 : AppColors.greyscale30),
        ),
        child: child,
      ),
    );
  }
}

/// 44×24 switch: EDF0F7 track off, black track on.
class AppToggle extends StatelessWidget {
  const AppToggle({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 44.r,
        height: 24.r,
        padding: EdgeInsets.all(2.r),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        decoration: BoxDecoration(
          color: value ? AppColors.greyscale200 : const Color(0xFFEDF0F7),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Container(
          width: 20.r,
          height: 20.r,
          decoration: BoxDecoration(color: AppColors.greyscale0, shape: BoxShape.circle, boxShadow: AppShadows.xSmall),
        ),
      ),
    );
  }
}
