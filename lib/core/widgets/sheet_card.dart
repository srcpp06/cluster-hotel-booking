import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'square_icon_button.dart';

/// Content of a "plain" floating sheet: title + close header, scrollable
/// body and an optional bordered footer.
class SheetCard extends StatelessWidget {
  const SheetCard({super.key, required this.title, required this.child, this.footer, this.onClose});

  final String title;
  final Widget child;
  final Widget? footer;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    const line = BorderSide(color: AppColors.greyscale30);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 12.w),
          decoration: const BoxDecoration(border: Border(bottom: line)),
          child: Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.title1)),
              SquareIconButton(
                icon: AppIcons.close,
                iconSize: 20,
                onPressed: onClose ?? () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
        Flexible(
          child: SingleChildScrollView(padding: EdgeInsets.all(16.w), child: child),
        ),
        if (footer != null)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
            decoration: const BoxDecoration(border: Border(top: line)),
            child: footer,
          ),
      ],
    );
  }
}
