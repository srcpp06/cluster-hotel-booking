import 'package:cluster_hotel_booking_app/cores/screens/document_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/create_password_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/registered_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/booking_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/chat_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/checkout_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/my_bookings_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/payment_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/refund_reschedule_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/check_in_date_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/duration_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/gallery_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/home_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_facilities_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_list_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_location_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_map_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_reviews_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/location_search_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/nearby_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/notifications_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/policy_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_guest_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_list_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/wishlist_screen.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/add_card_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/change_phone_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/delete_account_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/help_center_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/payment_methods_screen.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

/// Barcha sahifalar nomlari va ularni yaratish (Navigator 1.0, named routes).
class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const forgotPassword = '/forgot-password';
  static const createPassword = '/create-password';
  static const otp = '/otp';
  static const registered = '/registered';

  static const home = '/home';
  static const notifications = '/notifications';
  static const locationSearch = '/search/location';
  static const checkInDate = '/search/check-in';
  static const duration = '/search/duration';
  static const roomGuest = '/search/room-guest';
  static const hotelList = '/hotels';
  static const hotelMap = '/hotels/map';
  static const hotelDetail = '/hotel';
  static const gallery = '/gallery';
  static const facilities = '/hotel/facilities';
  static const reviews = '/hotel/reviews';
  static const hotelLocation = '/hotel/location';
  static const nearby = '/hotel/nearby';
  static const policy = '/hotel/policy';
  static const roomList = '/hotel/rooms';
  static const roomDetail = '/hotel/room';
  static const wishlist = '/wishlist';

  static const checkout = '/checkout';
  static const myBookings = '/my-bookings';
  static const bookingHistory = '/my-bookings/history';
  static const bookingDetail = '/booking';
  static const refundReschedule = '/booking/refund';
  static const paymentDetail = '/booking/payment';
  static const chat = '/chat';

  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const changePhone = '/profile/phone';
  static const paymentMethods = '/profile/payment';
  static const addCard = '/profile/payment/add';
  static const helpCenter = '/help';
  static const terms = '/terms';
  static const privacy = '/privacy';
  static const deleteAccount = '/profile/delete';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    final Widget page = switch (settings.name) {
      splash => const SplashScreen(),
      onboarding => const OnboardingScreen(),
      signIn => SignInScreen(redirectBack: args as bool? ?? false),
      signUp => const SignUpScreen(),
      forgotPassword => const ForgotPasswordScreen(),
      createPassword => CreatePasswordScreen(email: args as String),
      otp => OtpScreen(args: args as OtpArgs),
      registered => RegisteredScreen(user: args as AppUser),
      home => const HomeScreen(),
      notifications => const NotificationsScreen(),
      locationSearch => const LocationSearchScreen(),
      checkInDate => CheckInDateScreen(args: args as CalendarArgs?),
      duration => const DurationScreen(),
      roomGuest => const RoomGuestScreen(),
      hotelList => HotelListScreen(location: args as String),
      hotelMap => HotelMapScreen(args: args as HotelMapArgs),
      hotelDetail => HotelDetailScreen(hotel: args as Hotel),
      gallery => GalleryScreen(args: args as GalleryArgs),
      facilities => HotelFacilitiesScreen(hotel: args as Hotel),
      reviews => HotelReviewsScreen(hotel: args as Hotel),
      hotelLocation => HotelLocationScreen(hotel: args as Hotel),
      nearby => NearbyScreen(hotel: args as Hotel),
      policy => PolicyScreen(hotel: args as Hotel),
      roomList => RoomListScreen(hotel: args as Hotel),
      roomDetail => RoomDetailScreen(args: args as RoomDetailArgs),
      wishlist => const WishlistScreen(),
      checkout => CheckoutScreen(args: args as CheckoutArgs),
      myBookings => const MyBookingsScreen(),
      bookingHistory => const MyBookingsScreen(history: true),
      bookingDetail => BookingDetailScreen(bookingId: args as String),
      refundReschedule => RefundRescheduleScreen(bookingId: args as String),
      paymentDetail => PaymentDetailScreen(booking: args as Booking),
      chat => const ChatScreen(),
      profile => const ProfileScreen(),
      editProfile => const EditProfileScreen(),
      changePhone => const ChangePhoneScreen(),
      paymentMethods => const PaymentMethodsScreen(),
      addCard => const AddCardScreen(),
      helpCenter => const HelpCenterScreen(),
      terms => const DocumentScreen(type: DocumentType.terms),
      privacy => const DocumentScreen(type: DocumentType.privacy),
      deleteAccount => const DeleteAccountScreen(),
      _ => const SplashScreen(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
