import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/destination.dart';
import '../../domain/entities/hotel.dart';
import '../../domain/entities/search_query.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../datasources/hotel_catalog.dart';
import '../datasources/hotel_local_data_source.dart';

class HotelRepositoryImpl implements HotelRepository {
  const HotelRepositoryImpl(this._local);

  final HotelLocalDataSource _local;

  @override
  Future<Result<List<Hotel>>> searchHotels(SearchQuery query, {String keyword = ''}) async {
    try {
      return Success(await _local.search(query, keyword));
    } catch (_) {
      return const Error(UnexpectedFailure());
    }
  }

  @override
  Future<Result<Hotel>> getHotel(String id) async {
    final h = _local.find(id);
    return h == null ? const Error(NotFoundFailure('Hotel not found')) : Success(h);
  }

  @override
  Future<List<Destination>> destinations({String keyword = ''}) async => _local.destinations(keyword);

  @override
  Future<Destination> nearbyDestination() async => HotelCatalog.currentLocation;

  @override
  Future<List<Destination>> recentDestinations() async => _local.recent();

  @override
  Future<void> addRecentDestination(Destination d) =>
      _local.saveRecent([d, ..._local.recent().where((e) => e != d)].take(5).toList());

  @override
  Future<void> removeRecentDestination(Destination d) =>
      _local.saveRecent(_local.recent().where((e) => e != d).toList());

  @override
  Future<List<Hotel>> viewedHotels() async => _local.viewed().map(_local.find).whereType<Hotel>().toList();

  @override
  Future<void> addViewedHotel(String id) =>
      _local.saveViewed([id, ..._local.viewed().where((e) => e != id)].take(10).toList());

  @override
  Future<Set<String>> wishlistIds() async => _local.wishlist();

  @override
  Future<List<Hotel>> wishlist() async => _local.wishlist().map(_local.find).whereType<Hotel>().toList();

  @override
  Future<bool> toggleWishlist(String id) async {
    final ids = _local.wishlist();
    final added = ids.add(id);
    if (!added) ids.remove(id);
    await _local.saveWishlist(ids);
    return added;
  }

  @override
  Future<Set<DateTime>> soldOutDates() async => _local.soldOut();
}
