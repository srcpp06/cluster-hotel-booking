import 'package:cluster_hotel_booking_app/features/hotel/data/datasources/hotel_mock_data_source.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/repositories/hotel_repository.dart';

class HotelRepositoryImpl implements HotelRepository {
  final HotelMockDataSource dataSource;

  HotelRepositoryImpl(this.dataSource);

  @override
  Future<List<Hotel>> searchHotels({
    required String location,
    String keyword = '',
    HotelFilter filter = const HotelFilter(),
  }) async {
    final all = await dataSource.fetchHotels();
    // "Sanur, Bali" -> "sanur"; "Bali" -> barcha Bali mehmonxonalari
    final area = location.split(',').first.trim().toLowerCase();
    final key = keyword.trim().toLowerCase();

    return all.where((h) {
      final byLocation =
          area.isEmpty ||
          h.area.toLowerCase().contains(area) ||
          h.city.toLowerCase().contains(area);
      final byKeyword =
          key.isEmpty ||
          h.name.toLowerCase().contains(key) ||
          h.location.toLowerCase().contains(key);
      final byStars = filter.stars.isEmpty || filter.stars.contains(h.stars);
      final byRating =
          filter.minRating == null || h.rating >= filter.minRating!;
      final byPrice =
          h.pricePerNight >= filter.minPrice &&
          h.pricePerNight <= filter.maxPrice;
      final byRefund = !filter.refundOnly || h.refundable;
      return byLocation &&
          byKeyword &&
          byStars &&
          byRating &&
          byPrice &&
          byRefund;
    }).toList();
  }

  @override
  Hotel? getHotelById(String id) {
    for (final h in HotelMockDataSource.hotels) {
      if (h.id == id) return h;
    }
    return null;
  }

  @override
  List<LocationSuggestion> getLocationSuggestions() =>
      HotelMockDataSource.suggestions;
}
