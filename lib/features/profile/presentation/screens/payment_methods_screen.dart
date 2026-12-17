import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/segmented_tabs.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/payment_methods_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/payment_card_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  int _tab = 0;
  late final _paypal = TextEditingController(
    text: context.read<PaymentMethodsCubit>().state.paypal ?? '',
  );

  @override
  void initState() {
    super.initState();
    _paypal.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _paypal.dispose();
    super.dispose();
  }

  Future<void> _remove(PaymentCard card) async {
    final ok = await showConfirmSheet(
      context,
      title: 'Remove card',
      message: 'Remove ${card.masked} from saved cards?',
      confirmText: 'Remove',
      danger: true,
    );
    if (ok && mounted) {
      await context.read<PaymentMethodsCubit>().removeCard(card.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PaymentMethodsCubit>().state;
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Payment'),
            Gap(16.h),
            SegmentedTabs(
              items: const ['Credit Card', 'PayPal'],
              selectedIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            Gap(16.h),
            if (_tab == 0) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Saved Credit Card',
                      style: context.textStyles.title1.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ),
                  if (state.canAddCard)
                    AppButton(
                      text: 'Add New Card',
                      width: 140.w,
                      height: 32.h,
                      icon: const Icon(Icons.add, size: 16),
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.addCard),
                    ),
                ],
              ),
              Gap(16.h),
              for (final card in state.cards)
                AppCard(
                  margin: EdgeInsets.only(bottom: 8.h),
                  shadow: false,
                  color: colors.greyscale05,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card.holder,
                                  style: context.textStyles.paragraph1.copyWith(
                                    color: colors.greyscale100,
                                  ),
                                ),
                                Text(
                                  '${card.city}, ${card.country}',
                                  style: context.textStyles.paragraph2.copyWith(
                                    color: colors.greyscale75,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _remove(card),
                            icon: Icon(
                              Icons.delete_outline,
                              color: colors.error90,
                            ),
                          ),
                        ],
                      ),
                      Gap(8.h),
                      Text(
                        card.masked,
                        style: context.textStyles.headline4.copyWith(
                          color: colors.greyscale100,
                        ),
                      ),
                      Gap(8.h),
                      Row(
                        children: [
                          _Meta('Expiration', card.expiry),
                          Gap(48.w),
                          _Meta('CVV', '***'),
                          const Spacer(),
                          CardBrandLogo(brand: card.brand, size: 18),
                        ],
                      ),
                    ],
                  ),
                ),
              Gap(8.h),
              Text(
                'Maximum limit is ${PaymentRepository.maxCards} card',
                textAlign: TextAlign.center,
                style: context.textStyles.paragraph1.copyWith(
                  color: colors.greyscale75,
                ),
              ),
            ] else
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PayPal',
                      style: context.textStyles.title1.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                    Gap(12.h),
                    AppTextField(
                      hintText: 'Input your PayPal account',
                      controller: _paypal,
                      prefixIcon: Icons.paypal,
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                    ),
                    Gap(12.h),
                    AppButton(
                      text: 'Save',
                      onPressed:
                          AppValidators.email(_paypal.text) == null &&
                              _paypal.text.trim() != state.paypal
                          ? () async {
                              await context
                                  .read<PaymentMethodsCubit>()
                                  .savePaypal(_paypal.text.trim());
                              if (context.mounted) {
                                showAppSnack(context, 'PayPal account saved');
                              }
                            }
                          : null,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final String label;
  final String value;

  const _Meta(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textStyles.paragraph1.copyWith(
            color: context.appColors.greyscale100,
          ),
        ),
        Text(
          value,
          style: context.textStyles.paragraph1.copyWith(
            color: context.appColors.greyscale75,
          ),
        ),
      ],
    );
  }
}
