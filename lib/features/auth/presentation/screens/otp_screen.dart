import 'dart:async';

import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/otp_input.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/step_progress.dart';
import 'package:cluster_hotel_booking_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// OTP sahifasi qayta ishlatiladi: login, sign up, telefonni o'zgartirish,
/// akkauntni o'chirish. Kod to'g'ri bo'lsa [onVerified] chaqiriladi.
class OtpArgs {
  final String title;
  final String destination;
  final List<String>? steps;
  final int currentStep;
  final bool showDestination;
  final Future<void> Function(BuildContext context) onVerified;

  const OtpArgs({
    required this.title,
    required this.destination,
    required this.onVerified,
    this.steps,
    this.currentStep = 0,
    this.showDestination = true,
  });
}

class OtpScreen extends StatefulWidget {
  final OtpArgs args;

  const OtpScreen({super.key, required this.args});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _code = '';
  bool _error = false;
  bool _verifying = false;
  int _seconds = 60;
  Timer? _timer;

  bool get _isEmail => widget.args.destination.contains('@');

  @override
  void initState() {
    super.initState();
    _send();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _send() async {
    await context.read<AuthRepository>().sendOtp(widget.args.destination);
    if (!mounted) return;
    showAppSnack(context, 'Demo: OTP code is ${AuthRepositoryImpl.demoOtp}');
    setState(() => _seconds = 60);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds == 0) return t.cancel();
      setState(() => _seconds--);
    });
  }

  Future<void> _onDigit(String d) async {
    if (_verifying || _code.length >= 6) return;
    setState(() {
      _code += d;
      _error = false;
    });
    if (_code.length < 6) return;

    setState(() => _verifying = true);
    final ok = await context.read<AuthRepository>().verifyOtp(_code);
    if (!mounted) return;
    if (ok) {
      await widget.args.onVerified(context);
      if (mounted) setState(() => _verifying = false);
    } else {
      setState(() {
        _verifying = false;
        _error = true;
        _code = '';
      });
      showAppSnack(context, 'Wrong OTP code. Try again.', error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                children: [
                  Gap(24.h),
                  const BrandHeader(),
                  Gap(16.h),
                  Row(
                    children: [
                      AppIconButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.pop(context),
                      ),
                      Gap(12.w),
                      Text(
                        args.title,
                        style: context.textStyles.headline3.copyWith(
                          color: colors.greyscale100,
                        ),
                      ),
                    ],
                  ),
                  Gap(16.h),
                  if (args.steps != null) ...[
                    StepProgress(steps: args.steps!, current: args.currentStep),
                    Gap(16.h),
                  ],
                  if (args.showDestination) ...[
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: colors.greyscale05,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isEmail
                                ? Icons.alternate_email
                                : Icons.phone_outlined,
                            size: 20.r,
                            color: colors.greyscale100,
                          ),
                          Gap(12.w),
                          Expanded(
                            child: Text(
                              args.destination,
                              style: context.textStyles.paragraph1.copyWith(
                                color: colors.greyscale100,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(16.h),
                  ],
                  Text(
                    'OTP Verification',
                    style: context.textStyles.title1.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colors.greyscale100,
                    ),
                  ),
                  Gap(4.h),
                  Text(
                    "We've sent the code to your ${_isEmail ? 'email' : 'phone'}, "
                    'please check it and input the code',
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                  Gap(16.h),
                  OtpDots(code: _code, hasError: _error),
                  Gap(16.h),
                  AppCard(
                    shadow: false,
                    borderColor: Colors.transparent,
                    color: colors.primary0,
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 22.r,
                          color: colors.greyscale100,
                        ),
                        Gap(12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Check your ${_isEmail ? 'email' : 'SMS'}',
                                style: context.textStyles.title2.copyWith(
                                  color: colors.greyscale100,
                                ),
                              ),
                              Text(
                                'Demo code: ${AuthRepositoryImpl.demoOtp}',
                                style: context.textStyles.paragraph1.copyWith(
                                  color: colors.greyscale100,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(12.h),
                  Center(
                    child: _verifying
                        ? SizedBox.square(
                            dimension: 24.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : TextButton(
                            onPressed: _seconds == 0 ? _send : null,
                            child: Text(
                              _seconds == 0
                                  ? 'Resend code'
                                  : 'Resend code in 00:${_seconds.toString().padLeft(2, '0')}',
                              style: context.textStyles.title2.copyWith(
                                color: _seconds == 0
                                    ? colors.primary90
                                    : colors.greyscale75,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
            NumericKeypad(
              onDigit: _onDigit,
              onBackspace: () {
                if (_code.isEmpty || _verifying) return;
                setState(() => _code = _code.substring(0, _code.length - 1));
              },
            ),
          ],
        ),
      ),
    );
  }
}
