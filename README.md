# Cluster — Hotel Booking (Flutter demo)

"Cluster – Hotel Booking App UI Kit" Figma dizayni asosida yozilgan, Android uchun to'liq ishlaydigan demo ilova. Backend o'rniga mock ma'lumotlar manbai ishlatiladi, shuning uchun ilova internetsiz ham to'liq ishlaydi.

## Ishga tushirish

```bash
flutter pub get
flutter run            # ulangan Android qurilma yoki emulyatorda
flutter build apk      # build/app/outputs/flutter-apk/app-release.apk
flutter test
```

Flutter 3.41 (Dart 3.11) bilan tekshirilgan.

## Demo ma'lumotlar

| Nima | Qiymat |
|---|---|
| Demo akkaunt | `johndoe@gmail.com` / `123456` |
| OTP kodi (har doim) | `123456` |
| Test karta | istalgan 16 xonali raqam, `MM/YY` kelajakdagi sana, 3 xonali CVV |

Yangi akkaunt ochish ham ishlaydi — foydalanuvchilar va sessiya qurilmada (`shared_preferences`) saqlanadi.

## Ekranlar va oqimlar

- **Onboarding**: splash → 3 slayd → Skip (mehmon rejimi) yoki Log in.
- **Auth**: Log In (Email/Phone) → OTP; Sign Up (Account → Review → Verification) → Registered; Forgot Password → Create New Password; ijtimoiy tarmoq tugmalari demo akkauntga kiradi.
- **Qidiruv**: joy (tavsiyalar, oxirgi qidiruvlar, "nearby"), kalendar (o'tgan va "sold out" kunlar yopiq), tunlar soni, xona va mehmonlar.
- **Mehmonxonalar**: ro'yxat (skeleton loading, qidiruv, Filter & Sort), xarita ko'rinishi, wishlist, detail (galereya, qulayliklar, sharhlar va yulduz bo'yicha filtr, joylashuv, yaqin joylar, qoidalar), xona turlari va xona tafsiloti.
- **Checkout**: Guest → Payment (saqlangan karta / yangi karta / PayPal) → Review → Pay. Mehmon rejimida xona tanlansa, avval login so'raladi.
- **My Bookings**: faol va tarix, bron tafsiloti, check-in / muddatidan oldin check-out, Refund va Reschedule (kalendar orqali), to'lov tafsiloti, baho va sharh, Customer Care chat.
- **Profile**: profilni tahrirlash, parolni almashtirish, telefonni OTP bilan almashtirish, kartalar (maks. 3) va PayPal, til, Help Center (FAQ), Terms/Privacy, Log Out, akkauntni o'chirish (rozilik + OTP).

## Arxitektura

Clean Architecture, har bir feature uch qatlamga bo'lingan:

```
lib/
  main.dart, app.dart          # kirish nuqtasi, DI (RepositoryProvider/BlocProvider)
  cores/                       # mavzu, router, validator, umumiy vidjetlar
  features/
    auth/      domain → data → presentation
    hotel/     domain → data → presentation
    booking/   domain → data → presentation
    onboarding/, profile/      presentation
```

- **domain** — entity'lar va repository shartnomalari (abstract class); Flutter'ga bog'liq emas.
- **data** — repository implementatsiyalari va ma'lumot manbalari (mock, SharedPreferences). Real API qo'shish uchun faqat shu qatlam almashtiriladi.
- **presentation** — Cubit (flutter_bloc) va ekranlar.

Xarita API kalit talab qilmasligi uchun statik xarita rasmi ustiga narx belgilari joylashtirilgan. Bronlar va kartalar xotirada saqlanadi (ilova qayta ochilganda namunaviy holatga qaytadi).
