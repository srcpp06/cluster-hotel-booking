import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentMethodsState extends Equatable {
  final List<PaymentCard> cards;
  final String? paypal;

  const PaymentMethodsState({this.cards = const [], this.paypal});

  bool get canAddCard => cards.length < PaymentRepository.maxCards;

  @override
  List<Object?> get props => [cards, paypal];
}

class PaymentMethodsCubit extends Cubit<PaymentMethodsState> {
  final PaymentRepository repository;

  PaymentMethodsCubit(this.repository)
    : super(
        PaymentMethodsState(
          cards: repository.getCards(),
          paypal: repository.getPaypal(),
        ),
      );

  void _refresh() => emit(
    PaymentMethodsState(
      cards: repository.getCards(),
      paypal: repository.getPaypal(),
    ),
  );

  Future<PaymentCard> addCard(PaymentCard card) async {
    final c = await repository.addCard(card);
    _refresh();
    return c;
  }

  Future<void> removeCard(String id) async {
    await repository.removeCard(id);
    _refresh();
  }

  Future<void> savePaypal(String? email) async {
    await repository.savePaypal(email);
    _refresh();
  }
}
