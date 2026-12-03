import '../../../../core/error/result.dart';
import '../entities/destination.dart';
import '../entities/hotel.dart';
import '../entities/search_query.dart';

abstract interface class HotelRepository {
  Future<Result<List<Hotel>>> searchHotels(SearchQuery query, {String keyword = ''});
  Future<Result<Hotel>> getHotel(String id);

  /// Suggested destinations, optionally filtered by [keyword].
  Future<List<Destination>> destinations({String keyword = ''});
  Future<Destination> nearbyDestination();
  Future<List<Destination>> recentDestinations();
  Future<void> addRecentDestination(Destination d);
  Future<void> removeRecentDestination(Destination d);

  /// Hotels the user opened recently ("Search history" on Home).
  Future<List<Hotel>> viewedHotels();
  Future<void> addViewedHotel(String id);

  Future<Set<String>> wishlistIds();
  Future<List<Hotel>> wishlist();

  /// Returns `true` when the hotel is now in the wishlist.
  Future<bool> toggleWishlist(String id);

  /// Dates on which no rooms are available.
  Future<Set<DateTime>> soldOutDates();
}
