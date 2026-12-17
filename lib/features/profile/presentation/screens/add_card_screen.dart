import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/payment_methods_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/card_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _form = CardFormControllers();
  bool _saving = false;

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await context.read<PaymentMethodsCubit>().addCard(_form.toCard());
      if (!mounted) return;
      showAppSnack(context, 'Card added');
      Navigator.pop(context);
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Add New Card'),
            Gap(24.h),
            CardForm(controllers: _form, onChanged: () => setState(() {})),
            Gap(24.h),
            AppButton(
              text: 'Save Card',
              isLoading: _saving,
              onPressed: _form.isValid ? _save : null,
            ),
          ],
        ),
      ),
    );
  }
}
