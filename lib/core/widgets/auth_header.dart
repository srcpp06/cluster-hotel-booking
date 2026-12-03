import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../theme/app_text_styles.dart';
import 'app_logo.dart';
import 'square_icon_button.dart';

/// Logo row (+ optional close button) followed by the screen title
/// (+ optional back button), as used throughout the auth flow.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, this.onClose, this.onBack});

  final String title;
  final VoidCallback? onClose;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const AppLogo(),
            const Spacer(),
            if (onClose != null) SquareIconButton(icon: Symbols.close_rounded, iconSize: 20, onPressed: onClose),
          ],
        ),
        SizedBox(height: 16.w),
        Row(
          children: [
            if (onBack != null) ...[
              SquareIconButton(icon: Symbols.arrow_back_rounded, iconSize: 20, onPressed: onBack),
              SizedBox(width: 12.w),
            ],
            Text(title, style: AppTextStyles.headline3),
          ],
        ),
      ],
    );
  }
}
