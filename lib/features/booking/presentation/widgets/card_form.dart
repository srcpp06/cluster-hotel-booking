import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Kartani kiritish formasi uchun controller'lar to'plami.
class CardFormControllers {
  final number = TextEditingController();
  final expiry = TextEditingController();
  final cvv = TextEditingController();
  final holder = TextEditingController();
  final address = TextEditingController();
  final city = TextEditingController();
  final zip = TextEditingController();
  String country = 'USA';

  List<TextEditingController> get all => [
    number,
    expiry,
    cvv,
    holder,
    address,
    city,
    zip,
  ];

  bool get isValid =>
      AppValidators.cardNumber(number.text) == null &&
      AppValidators.expiry(expiry.text) == null &&
      AppValidators.cvv(cvv.text) == null &&
      holder.text.trim().length >= 3 &&
      city.text.trim().isNotEmpty;

  PaymentCard toCard() => PaymentCard(
    id: DateTime.now().microsecondsSinceEpoch.toString(),
    number: number.text,
    holder: holder.text.trim(),
    expiry: expiry.text,
    cvv: cvv.text,
    address: address.text.trim(),
    city: city.text.trim(),
    country: country,
  );

  void dispose() {
    for (final c in all) {
      c.dispose();
    }
  }
}

class CardForm extends StatefulWidget {
  final CardFormControllers controllers;
  final VoidCallback onChanged;

  const CardForm({
    super.key,
    required this.controllers,
    required this.onChanged,
  });

  @override
  State<CardForm> createState() => _CardFormState();
}

class _CardFormState extends State<CardForm> {
  static const _countries = [
    'USA',
    'Indonesia',
    'Uzbekistan',
    'UK',
    'Germany',
    'Japan',
  ];

  Widget _field(
    TextEditingController c,
    String hint, {
    String? Function(String?)? validator,
    List<TextInputFormatter>? formatters,
    TextInputType? type,
    Widget? suffix,
  }) => TextFormField(
    controller: c,
    keyboardType: type,
    inputFormatters: formatters,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    validator: validator,
    onChanged: (_) => widget.onChanged(),
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: InputDecoration(hintText: hint, suffixIcon: suffix),
  );

  @override
  Widget build(BuildContext context) {
    final c = widget.controllers;
    final gap = Gap(12.h);
    return Column(
      children: [
        _field(
          c.number,
          '1234 1234 1234 1234',
          type: TextInputType.number,
          validator: AppValidators.cardNumber,
          formatters: [
            FilteringTextInputFormatter.digitsOnly,
            _CardNumberFormatter(),
          ],
          suffix: const Icon(Icons.credit_card),
        ),
        gap,
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: _field(
                c.expiry,
                'MM/YY',
                type: TextInputType.number,
                validator: AppValidators.expiry,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  _ExpiryFormatter(),
                ],
              ),
            ),
            Expanded(
              child: _field(
                c.cvv,
                'CVV',
                type: TextInputType.number,
                validator: AppValidators.cvv,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
              ),
            ),
          ],
        ),
        gap,
        _field(c.holder, 'Card holder name', validator: AppValidators.required),
        gap,
        _field(c.address, 'Address'),
        gap,
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: _field(c.city, 'City', validator: AppValidators.required),
            ),
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: c.country,
                items: [
                  for (final country in _countries)
                    DropdownMenuItem(value: country, child: Text(country)),
                ],
                onChanged: (v) {
                  c.country = v ?? c.country;
                  widget.onChanged();
                },
              ),
            ),
          ],
        ),
        gap,
        _field(
          c.zip,
          'Postal code',
          type: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }
}

/// 1234123412341234 -> 1234 1234 1234 1234
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(' ', '');
    final trimmed = digits.length > 16 ? digits.substring(0, 16) : digits;
    final buffer = StringBuffer();
    for (var i = 0; i < trimmed.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(trimmed[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// 1227 -> 12/27
class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll('/', '');
    if (digits.length > 4) digits = digits.substring(0, 4);
    final text = digits.length > 2
        ? '${digits.substring(0, 2)}/${digits.substring(2)}'
        : digits;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
