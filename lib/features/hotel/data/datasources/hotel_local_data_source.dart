import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/clock.dart';
import '../../domain/entities/destination.dart';
import '../../domain/entities/hotel.dart';
import '../../domain/entities/search_query.dart';
import 'hotel_catalog.dart';

class HotelLocalDataSource {
  HotelLocalDataSource(this._prefs, this._clock);

  final SharedPreferences _prefs;
  final Clock _clock;

  static const _wishlistKey = 'hotel.wishlist';
  static const _recentKey = 'hotel.recent_destinations';
  static const _viewedKey = 'hotel.viewed';
  static const latency = Duration(milliseconds: 400);

  Future<List<Hotel>> search(SearchQuery query, String keyword) async {
    await Future<void>.delayed(latency);
    final k = keyword.trim().toLowerCase();
    final region = query.destination?.region.toLowerCase();
    return HotelCatalog.hotels.where((h) {
      final matchesRegion = region == null || h.region.toLowerCase() == region;
      final matchesKeyword = k.isEmpty || h.name.toLowerCase().contains(k) || h.location.toLowerCase().contains(k);
      return matchesRegion && matchesKeyword;
    }).toList();
  }

  Hotel? find(String id) {
    for (final h in HotelCatalog.hotels) {
      if (h.id == id) return h;
    }
    return null;
  }

  List<Destination> destinations(String keyword) {
    final k = keyword.trim().toLowerCase();
    final all = HotelCatalog.destinations.where((d) => !d.region.startsWith('Jakarta') || k.isNotEmpty);
    if (k.isEmpty) return all.where((d) => d.region == 'Bali' && d.name != 'Sanur').toList();
    return all.where((d) => d.label.toLowerCase().contains(k)).toList();
  }

  List<Destination> recent() {
    final raw = _prefs.getStringList(_recentKey);
    if (raw == null) return [HotelCatalog.destinations.firstWhere((d) => d.name == 'Bandung')];
    return raw.map((s) {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return Destination(name: m['n'] as String, region: m['r'] as String, description: m['d'] as String);
    }).toList();
  }

  Future<void> saveRecent(List<Destination> list) => _prefs.setStringList(
    _recentKey,
    list.map((d) => jsonEncode({'n': d.name, 'r': d.region, 'd': d.description})).toList(),
  );

  List<String> viewed() => _prefs.getStringList(_viewedKey) ?? const ['sanur-resort', 'sanur-garden'];
  Future<void> saveViewed(List<String> ids) => _prefs.setStringList(_viewedKey, ids);

  Set<String> wishlist() => (_prefs.getStringList(_wishlistKey) ?? const []).toSet();
  Future<void> saveWishlist(Set<String> ids) => _prefs.setStringList(_wishlistKey, ids.toList());

  /// A couple of fully booked days a week out, for the calendar legend.
  Set<DateTime> soldOut() {
    final t = _clock.today();
    return {t.add(const Duration(days: 7))};
  }
}
