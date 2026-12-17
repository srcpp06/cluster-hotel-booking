import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:equatable/equatable.dart';

/// Bosh sahifadagi qidiruv parametrlari.
class SearchQuery extends Equatable {
  final String location;
  final DateTime checkIn;
  final int nights;
  final int rooms;
  final int adults;
  final int children;
  final int babies;

  const SearchQuery({
    required this.location,
    required this.checkIn,
    this.nights = 1,
    this.rooms = 1,
    this.adults = 2,
    this.children = 0,
    this.babies = 0,
  });

  factory SearchQuery.initial() => SearchQuery(
    location: '',
    checkIn: AppFormatters.dateOnly(DateTime.now()),
  );

  DateTime get checkOut => checkIn.add(Duration(days: nights));

  String get guestsLabel =>
      '$rooms Room, $adults Adult, $children Children'
      '${babies > 0 ? ', $babies Baby' : ''}';

  SearchQuery copyWith({
    String? location,
    DateTime? checkIn,
    int? nights,
    int? rooms,
    int? adults,
    int? children,
    int? babies,
  }) => SearchQuery(
    location: location ?? this.location,
    checkIn: checkIn ?? this.checkIn,
    nights: nights ?? this.nights,
    rooms: rooms ?? this.rooms,
    adults: adults ?? this.adults,
    children: children ?? this.children,
    babies: babies ?? this.babies,
  );

  @override
  List<Object?> get props => [
    location,
    checkIn,
    nights,
    rooms,
    adults,
    children,
    babies,
  ];
}

/// Filter & Sort oynasi qiymatlari.
class HotelFilter extends Equatable {
  final Set<int> stars;
  final double? minRating;
  final double minPrice;
  final double maxPrice;
  final bool refundOnly;

  const HotelFilter({
    this.stars = const {},
    this.minRating,
    this.minPrice = 0,
    this.maxPrice = 99999,
    this.refundOnly = false,
  });

  bool get isActive =>
      stars.isNotEmpty ||
      minRating != null ||
      minPrice > 0 ||
      maxPrice < 99999 ||
      refundOnly;

  HotelFilter copyWith({
    Set<int>? stars,
    double? Function()? minRating,
    double? minPrice,
    double? maxPrice,
    bool? refundOnly,
  }) => HotelFilter(
    stars: stars ?? this.stars,
    minRating: minRating != null ? minRating() : this.minRating,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    refundOnly: refundOnly ?? this.refundOnly,
  );

  @override
  List<Object?> get props => [stars, minRating, minPrice, maxPrice, refundOnly];
}

class LocationSuggestion extends Equatable {
  final String city;
  final String note;

  const LocationSuggestion(this.city, this.note);

  @override
  List<Object?> get props => [city];
}
