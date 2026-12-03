abstract final class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const signUp = '/sign-up';
  static const terms = '/terms';
  static const privacy = '/privacy';
  static const home = '/home';

  // Search
  static const searchLocation = '/search/location';
  static const searchDuration = '/search/duration';
  static const searchGuests = '/search/guests';
  static const searchCheckIn = '/search/check-in';

  // Hotels
  static const hotels = '/hotels';
  static const hotelMap = '/hotels/map';
  static const hotelFilter = '/hotels/filter';
  static const wishlist = '/wishlist';
  static String hotelDetail(String id) => '/hotel/$id';
  static String hotelGallery(String id) => '/hotel/$id/gallery';
  static String hotelFacilities(String id) => '/hotel/$id/facilities';
  static String hotelReviews(String id) => '/hotel/$id/reviews';
  static String hotelLocation(String id) => '/hotel/$id/location';
  static String hotelNearby(String id) => '/hotel/$id/nearby';
  static String hotelRooms(String id) => '/hotel/$id/rooms';
  static String roomDetail(String id, String roomId) => '/hotel/$id/rooms/$roomId';
  static String roomGallery(String id, String roomId) => '/hotel/$id/rooms/$roomId/gallery';
  static String roomReviews(String id, String roomId) => '/hotel/$id/rooms/$roomId/reviews';

  // Checkout
  static const checkout = '/checkout';

  // My bookings
  static const myBookings = '/bookings';
  static String bookingDetail(String id) => '/bookings/$id';
}
