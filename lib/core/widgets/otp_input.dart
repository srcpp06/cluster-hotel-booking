import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Group of 6 OTP digit indicators (filled dot / typed digit / empty ring).
class OtpDigits extends StatelessWidget {
  const OtpDigits({super.key, required this.code, this.length = 6, this.revealLast = true});

  final String code;
  final int length;

  /// Shows the most recently typed digit in clear text (while typing).
  final bool revealLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.w,
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale5,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < length; i++) _digit(i),
        ],
      ),
    );
  }

  Widget _digit(int i) {
    final typing = revealLast && code.length < length && i == code.length - 1;
    if (typing) {
      return SizedBox(
        width: 12.r,
        child: Text(code[i], textAlign: TextAlign.center, style: AppTextStyles.title2, overflow: TextOverflow.visible, softWrap: false),
      );
    }
    final filled = i < code.length;
    return Container(
      width: 12.r,
      height: 12.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? AppColors.greyscale150 : null,
        border: filled ? null : Border.all(color: AppColors.greyscale50),
      ),
    );
  }
}

/// In-app numeric keypad shown at the bottom of OTP screens.
class NumberKeypad extends StatefulWidget {
  const NumberKeypad({super.key, required this.onDigit, required this.onBackspace, this.footer});

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  /// Optional action shown below the keys (e.g. a "Done" button).
  final Widget? footer;

  @override
  State<NumberKeypad> createState() => _NumberKeypadState();
}

class _NumberKeypadState extends State<NumberKeypad> {
  String? _pressed;

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '<'],
    ];
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.greyscale0,
        border: Border(top: BorderSide(color: AppColors.greyscale30)),
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.w),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var r = 0; r < rows.length; r++) ...[
              if (r > 0) SizedBox(height: 12.w),
              Row(
                children: [
                  for (var c = 0; c < 3; c++) ...[
                    if (c > 0) SizedBox(width: 12.w),
                    Expanded(child: _key(rows[r][c])),
                  ],
                ],
              ),
            ],
            if (widget.footer != null) ...[SizedBox(height: 16.w), widget.footer!],
          ],
        ),
      ),
    );
  }

  Widget _key(String k) {
    if (k.isEmpty) return SizedBox(height: 50.w);
    final isBack = k == '<';
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = k),
      onTapCancel: () => setState(() => _pressed = null),
      onTapUp: (_) {
        setState(() => _pressed = null);
        HapticFeedback.selectionClick();
        isBack ? widget.onBackspace() : widget.onDigit(k);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        height: 50.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _pressed == k ? AppColors.greyscale15 : Colors.transparent,
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: isBack
            ? Icon(Symbols.backspace_rounded, size: 24.r, color: AppColors.greyscale100)
            : Text(k, style: AppTextStyles.headline4),
      ),
    );
  }
}
