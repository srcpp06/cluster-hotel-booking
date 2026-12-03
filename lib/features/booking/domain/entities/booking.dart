import 'package:equatable/equatable.dart';

import '../../../hotel/domain/entities/hotel.dart';

enum BookingStatus {
  waitingCheckIn('Waiting check-in'),
  checkedIn('Checked in'),
  completed('Completed'),
  cancelled('Cancelled');

  const BookingStatus(this.label);
  final String label;

  bool get isActive => this == waitingCheckIn || this == checkedIn;
}

class Booking extends Equatable {
  const Booking({
    required this.id,
    required this.hotel,
    required this.room,
    required this.offer,
    required this.checkIn,
    required this.nights,
    required this.rooms,
    required this.total,
    required this.status,
  });

  final String id;
  final Hotel hotel;
  final Room room;
  final RoomOffer offer;
  final DateTime checkIn;
  final int nights;
  final int rooms;
  final int total;
  final BookingStatus status;

  DateTime get checkOut => checkIn.add(Duration(days: nights));

  @override
  List<Object?> get props => [id, status];
}
