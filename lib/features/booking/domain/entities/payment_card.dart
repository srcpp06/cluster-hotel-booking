import 'package:equatable/equatable.dart';

enum CardBrand { visa, mastercard }

class PaymentCard extends Equatable {
  final String id;
  final String number;
  final String holder;
  final String expiry;
  final String cvv;
  final String address;
  final String city;
  final String country;

  const PaymentCard({
    required this.id,
    required this.number,
    required this.holder,
    required this.expiry,
    required this.cvv,
    this.address = '',
    this.city = 'New York',
    this.country = 'USA',
  });

  String get digits => number.replaceAll(RegExp(r'\D'), '');
  String get last4 =>
      digits.length >= 4 ? digits.substring(digits.length - 4) : digits;
  String get masked => '****-****-****-$last4';

  /// Visa 4 bilan, Mastercard 5 bilan boshlanadi.
  CardBrand get brand =>
      digits.startsWith('5') ? CardBrand.mastercard : CardBrand.visa;

  @override
  List<Object?> get props => [id, number, holder, expiry];
}

/// To'lov usuli: karta yoki PayPal hisobi.
class PaymentMethod extends Equatable {
  final PaymentCard? card;
  final String? paypalEmail;

  const PaymentMethod.card(PaymentCard this.card) : paypalEmail = null;
  const PaymentMethod.paypal(String this.paypalEmail) : card = null;

  bool get isPaypal => paypalEmail != null;
  String get title => isPaypal ? paypalEmail! : card!.masked;
  String get subtitle => isPaypal ? 'PayPal' : card!.holder;

  @override
  List<Object?> get props => [card, paypalEmail];
}
