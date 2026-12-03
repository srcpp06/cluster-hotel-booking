import 'package:equatable/equatable.dart';

import 'destination.dart';

class SearchQuery extends Equatable {
  const SearchQuery({
    required this.checkIn,
    this.destination,
    this.nights = 1,
    this.rooms = 1,
    this.adults = 2,
    this.children = 0,
    this.babies = 0,
  });

  final Destination? destination;
  final DateTime checkIn;
  final int nights;
  final int rooms;
  final int adults;
  final int children;
  final int babies;

  DateTime get checkOut => checkIn.add(Duration(days: nights));

  SearchQuery copyWith({
    Destination? destination,
    DateTime? checkIn,
    int? nights,
    int? rooms,
    int? adults,
    int? children,
    int? babies,
  }) => SearchQuery(
    destination: destination ?? this.destination,
    checkIn: checkIn ?? this.checkIn,
    nights: nights ?? this.nights,
    rooms: rooms ?? this.rooms,
    adults: adults ?? this.adults,
    children: children ?? this.children,
    babies: babies ?? this.babies,
  );

  @override
  List<Object?> get props => [destination, checkIn, nights, rooms, adults, children, babies];
}
