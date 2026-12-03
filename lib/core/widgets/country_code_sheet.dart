import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/countries.dart';
import 'app_bottom_sheet.dart';
import 'app_text_field.dart';

Future<Country?> showCountryCodeSheet(BuildContext context, {required Country selected}) {
  return showAppBottomSheet<Country>(
    context,
    builder: (_) => _CountryCodeSheet(selected: selected),
  );
}

/// Circular country flag.
class RoundFlag extends StatelessWidget {
  const RoundFlag(this.isoCode, {super.key, this.size = 24});

  final String isoCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CountryFlag.fromCountryCode(
      isoCode,
      theme: ImageTheme(shape: const Circle(), width: size.r, height: size.r),
    );
  }
}

class _CountryCodeSheet extends StatefulWidget {
  const _CountryCodeSheet({required this.selected});

  final Country selected;

  @override
  State<_CountryCodeSheet> createState() => _CountryCodeSheetState();
}

class _CountryCodeSheetState extends State<_CountryCodeSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final others = Countries.all
        .where((c) => c != widget.selected)
        .where((c) => q.isEmpty || c.name.toLowerCase().contains(q) || c.dialCode.contains(q))
        .toList();

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Country code', style: AppTextStyles.title1),
          SizedBox(height: 16.w),
          AppTextField(hintText: 'Search Country', onChanged: (v) => setState(() => _query = v)),
          SizedBox(height: 16.w),
          Text('Chosen', style: AppTextStyles.paragraph1),
          SizedBox(height: 8.w),
          _CountryTile(country: widget.selected, selected: true, onTap: () => Navigator.pop(context, widget.selected)),
          SizedBox(height: 8.w),
          Text('Others', style: AppTextStyles.paragraph1),
          SizedBox(height: 8.w),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: others.length,
              separatorBuilder: (_, _) => SizedBox(height: 8.w),
              itemBuilder: (_, i) => _CountryTile(
                country: others[i],
                onTap: () => Navigator.pop(context, others[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryTile extends StatelessWidget {
  const _CountryTile({required this.country, required this.onTap, this.selected = false});

  final Country country;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.greyscale15 : AppColors.greyscale5,
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        onTap: onTap,
        child: Container(
          height: 48.w,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              RoundFlag(country.isoCode),
              SizedBox(width: 12.w),
              Text(country.dialCode, style: AppTextStyles.title2),
              SizedBox(width: 8.w),
              Expanded(child: Text(country.name, style: AppTextStyles.paragraph1, overflow: TextOverflow.ellipsis)),
              if (selected) Icon(Symbols.check_rounded, size: 24.r, color: AppColors.greyscale100),
            ],
          ),
        ),
      ),
    );
  }
}
