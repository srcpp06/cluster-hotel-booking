import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:equatable/equatable.dart';

enum BookingStatus { waitingCheckIn, checkedIn, completed, refunded }

extension BookingStatusX on BookingStatus {
  String get label => switch (this) {
    BookingStatus.waitingCheckIn => 'Waiting check-in',
    BookingStatus.checkedIn => 'Checked in',
    BookingStatus.completed => 'Completed',
    BookingStatus.refunded => 'Refunded',
  };

  bool get isActive =>
      this == BookingStatus.waitingCheckIn || this == BookingStatus.checkedIn;
}

class GuestInfo extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String guestName;

  const GuestInfo({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.guestName,
  });

  @override
  List<Object?> get props => [firstName, lastName, email, phone, guestName];
}

class Booking extends Equatable {
  final String id;
  final Hotel hotel;
  final RoomType room;
  final RoomOffer offer;
  final DateTime checkIn;
  final int nights;
  final int rooms;
  final String roomNumber;
  final GuestInfo guest;
  final PaymentMethod payment;
  final BookingStatus status;
  final double? userRating;
  final String? userReview;

  const Booking({
    required this.id,
    required this.hotel,
    required this.room,
    required this.offer,
    required this.checkIn,
    required this.nights,
    required this.rooms,
    required this.roomNumber,
    required this.guest,
    required this.payment,
    required this.status,
    this.userRating,
    this.userReview,
  });

  DateTime get checkOut => checkIn.add(Duration(days: nights));

  double get roomPrice => offer.price * nights * rooms;
  double get tax => (roomPrice * .02).roundToDouble();
  double get total => roomPrice + tax;

  Booking copyWith({
    BookingStatus? status,
    DateTime? checkIn,
    double? userRating,
    String? userReview,
  }) => Booking(
    id: id,
    hotel: hotel,
    room: room,
    offer: offer,
    checkIn: checkIn ?? this.checkIn,
    nights: nights,
    rooms: rooms,
    roomNumber: roomNumber,
    guest: guest,
    payment: payment,
    status: status ?? this.status,
    userRating: userRating ?? this.userRating,
    userReview: userReview ?? this.userReview,
  );

  @override
  List<Object?> get props => [id, status, checkIn, userRating, userReview];
}
