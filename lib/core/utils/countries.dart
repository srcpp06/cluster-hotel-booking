import 'package:equatable/equatable.dart';

class Country extends Equatable {
  const Country(this.isoCode, this.dialCode, this.name);

  final String isoCode;
  final String dialCode;
  final String name;

  @override
  List<Object?> get props => [isoCode];
}

abstract final class Countries {
  static const unitedStates = Country('US', '+1', 'United State America');

  static const all = <Country>[
    unitedStates,
    Country('AF', '+93', 'Afghanistan'),
    Country('DZ', '+213', 'Algeria'),
    Country('AR', '+54', 'Argentina'),
    Country('AU', '+61', 'Australia'),
    Country('AT', '+43', 'Austria'),
    Country('AZ', '+994', 'Azerbaijan'),
    Country('BE', '+32', 'Belgium'),
    Country('BR', '+55', 'Brazil'),
    Country('CA', '+1', 'Canada'),
    Country('CN', '+86', 'China'),
    Country('DK', '+45', 'Denmark'),
    Country('EG', '+20', 'Egypt'),
    Country('FI', '+358', 'Finland'),
    Country('FR', '+33', 'France'),
    Country('DE', '+49', 'Germany'),
    Country('GR', '+30', 'Greece'),
    Country('IN', '+91', 'India'),
    Country('ID', '+62', 'Indonesia'),
    Country('IT', '+39', 'Italy'),
    Country('JP', '+81', 'Japan'),
    Country('KZ', '+7', 'Kazakhstan'),
    Country('KR', '+82', 'Korea, South'),
    Country('KG', '+996', 'Kyrgyzstan'),
    Country('MY', '+60', 'Malaysia'),
    Country('MX', '+52', 'Mexico'),
    Country('NL', '+31', 'Netherlands'),
    Country('NZ', '+64', 'New Zealand'),
    Country('NO', '+47', 'Norway'),
    Country('PL', '+48', 'Poland'),
    Country('PT', '+351', 'Portugal'),
    Country('QA', '+974', 'Qatar'),
    Country('RU', '+7', 'Russia'),
    Country('SA', '+966', 'Saudi Arabia'),
    Country('SG', '+65', 'Singapore'),
    Country('ES', '+34', 'Spain'),
    Country('SE', '+46', 'Sweden'),
    Country('CH', '+41', 'Switzerland'),
    Country('TJ', '+992', 'Tajikistan'),
    Country('TH', '+66', 'Thailand'),
    Country('TR', '+90', 'Turkey'),
    Country('TM', '+993', 'Turkmenistan'),
    Country('AE', '+971', 'United Arab Emirates'),
    Country('GB', '+44', 'United Kingdom'),
    Country('UZ', '+998', 'Uzbekistan'),
    Country('VN', '+84', 'Vietnam'),
  ];
}
