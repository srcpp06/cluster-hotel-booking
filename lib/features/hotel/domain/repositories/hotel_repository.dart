import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';

/// Domain qatlami faqat shu shartnomani biladi — ma'lumot qayerdan kelishi
/// (mock, REST API, Firebase) data qatlamining ishi.
abstract class HotelRepository {
  Future<List<Hotel>> searchHotels({
    required String location,
    String keyword = '',
    HotelFilter filter = const HotelFilter(),
  });

  Hotel? getHotelById(String id);

  List<LocationSuggestion> getLocationSuggestions();
}
