import 'package:equatable/equatable.dart';

import 'hotel.dart';

/// "Filter & Sort" criteria.
class HotelFilter extends Equatable {
  const HotelFilter({
    this.stars = const {},
    this.minRating,
    this.minPrice = 0,
    this.maxPrice = 99999,
    this.refundable = false,
  });

  final Set<int> stars;
  final double? minRating;
  final int minPrice;
  final int maxPrice;
  final bool refundable;

  bool get isActive => this != const HotelFilter();

  bool matches(Hotel h) =>
      (stars.isEmpty || stars.contains(h.stars)) &&
      (minRating == null || h.rating >= minRating!) &&
      h.pricePerNight >= minPrice &&
      h.pricePerNight <= maxPrice &&
      (!refundable || h.refundable);

  HotelFilter copyWith({
    Set<int>? stars,
    double? Function()? minRating,
    int? minPrice,
    int? maxPrice,
    bool? refundable,
  }) => HotelFilter(
    stars: stars ?? this.stars,
    minRating: minRating != null ? minRating() : this.minRating,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    refundable: refundable ?? this.refundable,
  );

  @override
  List<Object?> get props => [stars, minRating, minPrice, maxPrice, refundable];
}
