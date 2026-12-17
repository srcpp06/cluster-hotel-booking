import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/blur_bottom_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/cubit/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final ok = await showConfirmSheet(
      context,
      title: 'Log Out',
      message: 'Are you sure to Log Out?',
      confirmText: 'Log Out',
    );
    if (!ok || !context.mounted) return;
    await context.read<AuthCubit>().logout();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
  }

  Future<void> _rate(BuildContext context) async {
    var stars = 5;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Enjoying Cluster?'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++)
                IconButton(
                  onPressed: () => setState(() => stars = i),
                  icon: Icon(
                    i <= stars ? Icons.star_rounded : Icons.star_border_rounded,
                    color: ctx.appColors.warning90,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Later'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(ctx);
                showAppSnack(context, 'Thanks for rating us $stars ★');
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit c) => c.state.user);
    if (user == null) return const Scaffold();
    final colors = context.appColors;
    final language = context.watch<LanguageCubit>().state;
    final bookings = context.watch<BookingsCubit>().state;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'My Profile'),
            Gap(24.h),
            Center(
              child: Stack(
                children: [
                  AppImage(
                    'assets/images/avatar.jpg',
                    width: 80.r,
                    height: 80.r,
                    radius: 100,
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        color: colors.primary90,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: colors.greyscale0, width: 2),
                      ),
                      child: Icon(
                        Icons.verified,
                        size: 14.r,
                        color: colors.greyscale0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(12.h),
            Text(
              user.fullName,
              textAlign: TextAlign.center,
              style: context.textStyles.title1.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(24.h),
            AppCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.editProfile),
              child: Row(
                children: [
                  const IconBox(icon: Icons.person_outline),
                  Gap(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (user.email.isNotEmpty)
                          Text(
                            user.email,
                            style: context.textStyles.paragraph1.copyWith(
                              color: colors.greyscale100,
                            ),
                          ),
                        Text(
                          user.phone.isEmpty ? 'Add phone number' : user.phone,
                          style: context.textStyles.paragraph2.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.edit_outlined, color: colors.greyscale75),
                ],
              ),
            ),
            Gap(8.h),
            _MenuTile(
              icon: Icons.receipt_long_outlined,
              title: 'My Bookings',
              subtitle:
                  '${bookings.active(user.email).length} active, ${bookings.history(user.email).length} history',
              onTap: () => Navigator.pushNamed(context, AppRoutes.myBookings),
            ),
            _MenuTile(
              icon: Icons.credit_card_outlined,
              title: 'Payment',
              subtitle: 'Credit Card & PayPal',
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.paymentMethods),
            ),
            _MenuTile(
              icon: Icons.language,
              title: 'Language',
              subtitle: language,
              onTap: () => showBlurBottomSheet(
                context: context,
                builder: (_) => const _LanguageSheet(),
              ),
            ),
            _MenuTile(
              icon: Icons.help_outline,
              title: 'Help Center',
              subtitle: 'Help 24/7 for you',
              onTap: () => Navigator.pushNamed(context, AppRoutes.helpCenter),
            ),
            _MenuTile(
              icon: Icons.info_outline,
              title: 'Term & Condition',
              subtitle: 'Provide mutual comfort',
              onTap: () => Navigator.pushNamed(context, AppRoutes.terms),
            ),
            _MenuTile(
              icon: Icons.lock_outline,
              title: 'Privacy Policy',
              subtitle: 'We are care about privacy data',
              onTap: () => Navigator.pushNamed(context, AppRoutes.privacy),
            ),
            _MenuTile(
              icon: Icons.star_border_rounded,
              title: 'Rating Us',
              subtitle: 'Google Playstore / App Store',
              onTap: () => _rate(context),
            ),
            const _MenuTile(
              icon: Icons.laptop_outlined,
              title: 'App Version',
              subtitle: 'v1.0.0',
            ),
            _MenuTile(
              icon: Icons.logout,
              title: 'Logout',
              subtitle: 'Exit from account',
              danger: true,
              onTap: () => _logout(context),
            ),
            Gap(24.h),
            Center(child: AppLogo(size: 28.r)),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool danger;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.greyscale30)),
        ),
        child: Row(
          children: [
            IconBox(
              icon: icon,
              iconColor: danger ? colors.error90 : colors.greyscale100,
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textStyles.paragraph1.copyWith(
                      color: danger ? colors.error90 : colors.greyscale100,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.chevron_right_rounded, color: colors.greyscale100),
          ],
        ),
      ),
    );
  }
}

class _LanguageSheet extends StatefulWidget {
  const _LanguageSheet();

  @override
  State<_LanguageSheet> createState() => _LanguageSheetState();
}

class _LanguageSheetState extends State<_LanguageSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final selected = context.watch<LanguageCubit>().state;
    final others = LanguageCubit.languages
        .where((l) => l.$1 != selected && l.$1.toLowerCase().contains(_query))
        .toList();
    final chosen = LanguageCubit.languages.firstWhere((l) => l.$1 == selected);

    Widget tile((String, String) l, {bool isSelected = false}) => Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: colors.greyscale15,
        borderRadius: BorderRadius.circular(10.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(10.r),
          onTap: () {
            context.read<LanguageCubit>().select(l.$1);
            Navigator.pop(context);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Row(
              children: [
                Text(l.$2, style: TextStyle(fontSize: 20.sp)),
                Gap(12.w),
                Expanded(
                  child: Text(
                    l.$1,
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                ),
                if (isSelected) Icon(Icons.check, color: colors.greyscale100),
              ],
            ),
          ),
        ),
      ),
    );

    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.all(16.r),
      children: [
        Text(
          'Language',
          style: context.textStyles.title1.copyWith(color: colors.greyscale100),
        ),
        Gap(12.h),
        TextField(
          onChanged: (v) => setState(() => _query = v.toLowerCase()),
          decoration: const InputDecoration(hintText: 'Search language'),
        ),
        Gap(12.h),
        Text(
          'Chosen',
          style: context.textStyles.paragraph1.copyWith(
            color: colors.greyscale100,
          ),
        ),
        Gap(8.h),
        tile(chosen, isSelected: true),
        Text(
          'Others',
          style: context.textStyles.paragraph1.copyWith(
            color: colors.greyscale100,
          ),
        ),
        Gap(8.h),
        for (final l in others) tile(l),
      ],
    );
  }
}
