import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tanlangan til nomini saqlaydi (UI matnlari demo'da inglizcha qoladi).
class LanguageCubit extends Cubit<String> {
  static const _key = 'language';
  final SharedPreferences prefs;

  LanguageCubit(this.prefs) : super(prefs.getString(_key) ?? 'English');

  static const languages = [
    ('English', '🇺🇸'),
    ('Uzbek', '🇺🇿'),
    ('Russian', '🇷🇺'),
    ('Indonesian', '🇮🇩'),
    ('Arabic', '🇸🇦'),
    ('Chinese', '🇨🇳'),
    ('French', '🇫🇷'),
    ('German', '🇩🇪'),
    ('Japanese', '🇯🇵'),
    ('Korean', '🇰🇷'),
    ('Spanish', '🇪🇸'),
    ('Turkish', '🇹🇷'),
  ];

  void select(String language) {
    prefs.setString(_key, language);
    emit(language);
  }
}
