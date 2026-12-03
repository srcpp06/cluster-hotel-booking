import '../../../../core/error/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/hotel.dart';
import '../entities/search_query.dart';
import '../repositories/hotel_repository.dart';

typedef SearchHotelsParams = ({SearchQuery query, String keyword});

class SearchHotels implements UseCase<List<Hotel>, SearchHotelsParams> {
  const SearchHotels(this._repo);
  final HotelRepository _repo;

  @override
  Future<Result<List<Hotel>>> call(SearchHotelsParams p) => _repo.searchHotels(p.query, keyword: p.keyword);
}

/// Loads a hotel and records it in the "Search history" strip.
class GetHotel implements UseCase<Hotel, String> {
  const GetHotel(this._repo);
  final HotelRepository _repo;

  @override
  Future<Result<Hotel>> call(String id) async {
    final r = await _repo.getHotel(id);
    if (r.isSuccess) await _repo.addViewedHotel(id);
    return r;
  }
}

class ToggleWishlist implements UseCase<bool, String> {
  const ToggleWishlist(this._repo);
  final HotelRepository _repo;

  @override
  Future<Result<bool>> call(String id) async => Success(await _repo.toggleWishlist(id));
}
