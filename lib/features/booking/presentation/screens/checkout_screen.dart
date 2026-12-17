import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/agree_checkbox.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_phone_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/segmented_tabs.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/step_progress.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/payment_methods_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/card_form.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/checkout_summary_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/payment_card_tile.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';

class CheckoutArgs {
  final Hotel hotel;
  final RoomType room;
  final RoomOffer offer;

  const CheckoutArgs({
    required this.hotel,
    required this.room,
    required this.offer,
  });
}

/// Checkout 3 bosqichdan iborat: Guest -> Payment -> Review.
class CheckoutScreen extends StatefulWidget {
  final CheckoutArgs args;

  const CheckoutScreen({super.key, required this.args});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const _steps = ['Guest', 'Payment', 'Review'];

  int _step = 0;
  bool _paying = false;

  // Guest
  late final _user = context.read<AuthCubit>().state.user!;
  late final _first = TextEditingController(text: _user.firstName);
  late final _last = TextEditingController(text: _user.lastName);
  late final _email = TextEditingController(text: _user.email);
  late final _phone = PhoneController(initialValue: _parsePhone(_user.phone));
  final _guestName = TextEditingController();
  bool _iAmGuest = true;

  // Payment
  int _payTab = 0;
  PaymentCard? _selectedCard;
  bool _useNewCard = false;
  final _cardForm = CardFormControllers();
  final _paypal = TextEditingController();

  bool _agree = false;

  late final _query = context.read<SearchCubit>().state.query;

  static PhoneNumber _parsePhone(String phone) {
    try {
      return PhoneNumber.parse(phone);
    } catch (_) {
      return const PhoneNumber(isoCode: IsoCode.US, nsn: '');
    }
  }

  @override
  void initState() {
    super.initState();
    for (final c in [_first, _last, _email, _guestName, _paypal]) {
      c.addListener(_refresh);
    }
    _phone.addListener(_refresh);
    final cards = context.read<PaymentMethodsCubit>().state.cards;
    _selectedCard = cards.isEmpty ? null : cards.first;
    _useNewCard = cards.isEmpty;
    _paypal.text = context.read<PaymentMethodsCubit>().state.paypal ?? '';
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    for (final c in [_first, _last, _email, _guestName, _paypal]) {
      c.dispose();
    }
    _phone.dispose();
    _cardForm.dispose();
    super.dispose();
  }

  bool get _guestValid =>
      _first.text.trim().isNotEmpty &&
      _last.text.trim().isNotEmpty &&
      (_email.text.isEmpty || AppValidators.email(_email.text) == null) &&
      AppPhoneField.isValid(_phone.value) &&
      (_iAmGuest || AppValidators.validateName(_guestName.text) == null);

  bool get _paymentValid => _payTab == 0
      ? (_useNewCard ? _cardForm.isValid : _selectedCard != null)
      : AppValidators.email(_paypal.text) == null;

  bool get _canContinue => switch (_step) {
    0 => _guestValid,
    1 => _paymentValid,
    _ => _agree,
  };

  PaymentMethod get _method => _payTab == 1
      ? PaymentMethod.paypal(_paypal.text.trim())
      : PaymentMethod.card(_useNewCard ? _cardForm.toCard() : _selectedCard!);

  GuestInfo get _guest => GuestInfo(
    firstName: _first.text.trim(),
    lastName: _last.text.trim(),
    email: _email.text.trim(),
    phone: _phone.value.international,
    guestName: _iAmGuest
        ? '${_first.text.trim()} ${_last.text.trim()}'
        : _guestName.text.trim(),
  );

  double get _total {
    final room = widget.args.offer.price * _query.nights * _query.rooms;
    return room + (room * .02).roundToDouble();
  }

  Future<void> _next() async {
    FocusScope.of(context).unfocus();
    if (_step == 1) {
      final payments = context.read<PaymentMethodsCubit>();
      // Yangi kartani saqlash (limitga yetmagan bo'lsa)
      if (_payTab == 0 && _useNewCard && payments.state.canAddCard) {
        final card = await payments.addCard(_cardForm.toCard());
        setState(() {
          _selectedCard = card;
          _useNewCard = false;
        });
      }
      if (_payTab == 1) await payments.savePaypal(_paypal.text.trim());
    }
    if (_step < 2) return setState(() => _step++);
    await _pay();
  }

  Future<void> _pay() async {
    setState(() => _paying = true);
    final a = widget.args;
    final booking = await context.read<BookingsCubit>().create(
      Booking(
        id: '',
        hotel: a.hotel,
        room: a.room,
        offer: a.offer,
        checkIn: _query.checkIn,
        nights: _query.nights,
        rooms: _query.rooms,
        roomNumber: '',
        guest: _guest,
        payment: _method,
        status: BookingStatus.waitingCheckIn,
      ),
    );
    if (!mounted) return;
    setState(() => _paying = false);
    await showSuccessSheet(
      context,
      title: 'Payment success',
      message: 'Your booking ${booking.id} is confirmed. See you soon!',
      buttonText: 'See booking',
    );
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.bookingDetail,
      (r) => r.settings.name == AppRoutes.home,
      arguments: booking.id,
    );
  }

  void _back() {
    if (_step > 0) {
      setState(() => _step--);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.args;
    return PopScope(
      canPop: _step == 0 && !_paying,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_paying) _back();
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                  children: [
                    AppHeader(title: 'Checkout', onBack: _back),
                    Gap(16.h),
                    StepProgress(steps: _steps, current: _step + 1),
                    Gap(16.h),
                    CheckoutSummaryCard(
                      hotel: a.hotel,
                      offer: a.offer,
                      checkIn: _query.checkIn,
                      nights: _query.nights,
                      rooms: _query.rooms,
                    ),
                    Gap(16.h),
                    ...switch (_step) {
                      0 => _guestStep(),
                      1 => _paymentStep(),
                      _ => _reviewStep(),
                    },
                  ],
                ),
              ),
              TotalBottomBar(
                total: _total,
                buttonText: _step == 2 ? 'Pay' : 'Continue',
                isLoading: _paying,
                onTotalTap: () =>
                    showAppPriceInfo(context, a.offer, _query.nights),
                onPressed: _canContinue ? _next : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _guestStep() {
    final colors = context.appColors;
    Widget radio(bool value, String text) => InkWell(
      onTap: () => setState(() => _iAmGuest = value),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            Icon(
              _iAmGuest == value
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: _iAmGuest == value
                  ? colors.greyscale200
                  : colors.greyscale50,
            ),
            Gap(10.w),
            Text(
              text,
              style: context.textStyles.paragraph1.copyWith(
                color: colors.greyscale100,
              ),
            ),
          ],
        ),
      ),
    );
    return [
      AppCard(
        child: Column(
          children: [
            Row(
              spacing: 12.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField(
                    label: 'First name',
                    hintText: 'First name',
                    controller: _first,
                    validator: AppValidators.required,
                  ),
                ),
                Expanded(
                  child: AppTextField(
                    label: 'Last name',
                    hintText: 'Last name',
                    controller: _last,
                    validator: AppValidators.required,
                  ),
                ),
              ],
            ),
            Gap(16.h),
            AppTextField(
              label: 'Email',
              hintText: 'Input your email',
              controller: _email,
              readOnly: _user.email.isNotEmpty,
              prefixIcon: Icons.mail_outline,
              validator: (v) =>
                  (v == null || v.isEmpty) ? null : AppValidators.email(v),
            ),
            Gap(16.h),
            AppPhoneField(label: 'Phone', controller: _phone),
          ],
        ),
      ),
      Gap(16.h),
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Guest',
              style: context.textStyles.paragraph1.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(8.h),
            radio(true, 'I am the guest'),
            radio(false, "I'm booking for another person"),
            if (!_iAmGuest) ...[
              Gap(8.h),
              AppTextField(
                label: "Guest's full name",
                hintText: 'Input guest name',
                controller: _guestName,
                validator: AppValidators.validateName,
              ),
            ],
          ],
        ),
      ),
    ];
  }

  List<Widget> _paymentStep() {
    final colors = context.appColors;
    final cards = context.watch<PaymentMethodsCubit>().state.cards;
    return [
      SegmentedTabs(
        items: const ['Credit Card', 'PayPal'],
        selectedIndex: _payTab,
        onChanged: (i) => setState(() => _payTab = i),
      ),
      Gap(16.h),
      if (_payTab == 0) ...[
        if (cards.isNotEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved Credit Card',
                  style: context.textStyles.title1.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colors.greyscale100,
                  ),
                ),
                Gap(12.h),
                SizedBox(
                  height: 64.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: cards.length,
                    separatorBuilder: (_, _) => Gap(12.w),
                    itemBuilder: (_, i) => PaymentCardTile(
                      card: cards[i],
                      selected:
                          !_useNewCard && _selectedCard?.id == cards[i].id,
                      onTap: () => setState(() {
                        _selectedCard = cards[i];
                        _useNewCard = false;
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(16.h),
        ],
        AppCard(
          child: Column(
            children: [
              InkWell(
                onTap: () => setState(() => _useNewCard = !_useNewCard),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Want to use new credit card?',
                        style: context.textStyles.title1.copyWith(
                          fontWeight: FontWeight.w500,
                          color: colors.greyscale100,
                        ),
                      ),
                    ),
                    Checkbox(
                      value: _useNewCard,
                      activeColor: colors.greyscale200,
                      onChanged: (v) =>
                          setState(() => _useNewCard = v ?? false),
                    ),
                  ],
                ),
              ),
              if (_useNewCard) ...[
                Gap(12.h),
                CardForm(controllers: _cardForm, onChanged: _refresh),
              ],
            ],
          ),
        ),
      ] else
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PayPal',
                style: context.textStyles.title1.copyWith(
                  fontWeight: FontWeight.w500,
                  color: colors.greyscale100,
                ),
              ),
              Gap(12.h),
              AppTextField(
                hintText: 'Input your PayPal account',
                controller: _paypal,
                prefixIcon: Icons.paypal,
                keyboardType: TextInputType.emailAddress,
                validator: AppValidators.email,
              ),
            ],
          ),
        ),
    ];
  }

  List<Widget> _reviewStep() {
    final colors = context.appColors;
    final g = _guest;
    final m = _method;
    Widget header(String title, String action, VoidCallback onTap) => Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: context.textStyles.title1.copyWith(
              fontWeight: FontWeight.w500,
              color: colors.greyscale100,
            ),
          ),
        ),
        LinkText(action, onTap: onTap),
      ],
    );
    return [
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header('Contact detail', 'Edit', () => setState(() => _step = 0)),
            Gap(8.h),
            InfoRow(label: 'First name', value: g.firstName),
            InfoRow(label: 'Last name', value: g.lastName),
            if (g.email.isNotEmpty) InfoRow(label: 'Email', value: g.email),
            InfoRow(label: 'Phone', value: g.phone),
            Gap(12.h),
            Text(
              'Guest detail',
              style: context.textStyles.title1.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.greyscale100,
              ),
            ),
            Gap(4.h),
            InfoRow(label: "Guest's full name", value: g.guestName),
          ],
        ),
      ),
      Gap(16.h),
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header('Payment', 'Change', () => setState(() => _step = 1)),
            Gap(12.h),
            Container(
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                color: colors.greyscale05,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: colors.greyscale30),
              ),
              child: Row(
                children: [
                  m.isPaypal
                      ? Icon(
                          Icons.paypal,
                          color: const Color(0xFF003087),
                          size: 24.r,
                        )
                      : CardBrandLogo(brand: m.card!.brand, size: 12),
                  Gap(14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.title,
                          style: context.textStyles.paragraph1.copyWith(
                            color: colors.greyscale100,
                          ),
                        ),
                        Text(
                          m.subtitle,
                          style: context.textStyles.paragraph2.copyWith(
                            color: colors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.verified, size: 20.r, color: colors.greyscale100),
                ],
              ),
            ),
          ],
        ),
      ),
      Gap(16.h),
      AgreeCheckbox(
        value: _agree,
        suffix: 'for room reservation',
        onChanged: (v) => setState(() => _agree = v),
      ),
    ];
  }
}
