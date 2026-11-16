import 'dart:ui';

import 'package:intl/intl.dart';

class AppCurrency {
  final String code;
  final String symbol;
  final String name;
  final String country;
  final String flag;

  const AppCurrency({
    required this.code,
    required this.symbol,
    required this.name,
    required this.country,
    required this.flag,
  });

  static const AppCurrency defaultCurrency = AppCurrency(
    code: 'INR',
    symbol: '₹',
    name: 'Indian Rupee',
    country: 'India',
    flag: '🇮🇳',
  );

  static const List<AppCurrency> supportedCurrencies = [
    defaultCurrency,
    AppCurrency(
      code: 'USD',
      symbol: '\$',
      name: 'US Dollar',
      country: 'United States',
      flag: '🇺🇸',
    ),
    AppCurrency(
      code: 'EUR',
      symbol: '€',
      name: 'Euro',
      country: 'Eurozone',
      flag: '🇪🇺',
    ),
    AppCurrency(
      code: 'GBP',
      symbol: '£',
      name: 'British Pound',
      country: 'United Kingdom',
      flag: '🇬🇧',
    ),
    AppCurrency(
      code: 'AED',
      symbol: 'AED',
      name: 'UAE Dirham',
      country: 'United Arab Emirates',
      flag: '🇦🇪',
    ),
    AppCurrency(
      code: 'SAR',
      symbol: 'SAR',
      name: 'Saudi Riyal',
      country: 'Saudi Arabia',
      flag: '🇸🇦',
    ),
    AppCurrency(
      code: 'CAD',
      symbol: 'CA\$',
      name: 'Canadian Dollar',
      country: 'Canada',
      flag: '🇨🇦',
    ),
    AppCurrency(
      code: 'AUD',
      symbol: 'A\$',
      name: 'Australian Dollar',
      country: 'Australia',
      flag: '🇦🇺',
    ),
    AppCurrency(
      code: 'SGD',
      symbol: 'S\$',
      name: 'Singapore Dollar',
      country: 'Singapore',
      flag: '🇸🇬',
    ),
    AppCurrency(
      code: 'JPY',
      symbol: '¥',
      name: 'Japanese Yen',
      country: 'Japan',
      flag: '🇯🇵',
    ),
    AppCurrency(
      code: 'KWD',
      symbol: 'KD',
      name: 'Kuwaiti Dinar',
      country: 'Kuwait',
      flag: '🇰🇼',
    ),
    AppCurrency(
      code: 'QAR',
      symbol: 'QR',
      name: 'Qatari Riyal',
      country: 'Qatar',
      flag: '🇶🇦',
    ),
    AppCurrency(
      code: 'OMR',
      symbol: 'OMR',
      name: 'Omani Rial',
      country: 'Oman',
      flag: '🇴🇲',
    ),
    AppCurrency(
      code: 'BHD',
      symbol: 'BD',
      name: 'Bahraini Dinar',
      country: 'Bahrain',
      flag: '🇧🇭',
    ),
    AppCurrency(
      code: 'MYR',
      symbol: 'RM',
      name: 'Malaysian Ringgit',
      country: 'Malaysia',
      flag: '🇲🇾',
    ),
    AppCurrency(
      code: 'CHF',
      symbol: 'CHF',
      name: 'Swiss Franc',
      country: 'Switzerland',
      flag: '🇨🇭',
    ),
    AppCurrency(
      code: 'CNY',
      symbol: '¥',
      name: 'Chinese Yuan',
      country: 'China',
      flag: '🇨🇳',
    ),
    AppCurrency(
      code: 'NZD',
      symbol: 'NZ\$',
      name: 'New Zealand Dollar',
      country: 'New Zealand',
      flag: '🇳🇿',
    ),
    AppCurrency(
      code: 'BRL',
      symbol: 'R\$',
      name: 'Brazilian Real',
      country: 'Brazil',
      flag: '🇧🇷',
    ),
    AppCurrency(
      code: 'ZAR',
      symbol: 'R',
      name: 'South African Rand',
      country: 'South Africa',
      flag: '🇿🇦',
    ),
    AppCurrency(
      code: 'PHP',
      symbol: '₱',
      name: 'Philippine Peso',
      country: 'Philippines',
      flag: '🇵🇭',
    ),
    AppCurrency(
      code: 'THB',
      symbol: '฿',
      name: 'Thai Baht',
      country: 'Thailand',
      flag: '🇹🇭',
    ),
    AppCurrency(
      code: 'IDR',
      symbol: 'Rp',
      name: 'Indonesian Rupiah',
      country: 'Indonesia',
      flag: '🇮🇩',
    ),
    AppCurrency(
      code: 'PKR',
      symbol: 'Rs',
      name: 'Pakistani Rupee',
      country: 'Pakistan',
      flag: '🇵🇰',
    ),
    AppCurrency(
      code: 'BDT',
      symbol: '৳',
      name: 'Bangladeshi Taka',
      country: 'Bangladesh',
      flag: '🇧🇩',
    ),
    AppCurrency(
      code: 'LKR',
      symbol: 'Rs',
      name: 'Sri Lankan Rupee',
      country: 'Sri Lanka',
      flag: '🇱🇰',
    ),
    AppCurrency(
      code: 'NPR',
      symbol: 'रू',
      name: 'Nepalese Rupee',
      country: 'Nepal',
      flag: '🇳🇵',
    ),
  ];

  static AppCurrency fromCode(String? code) {
    if (code == null || code.trim().isEmpty) return defaultCurrency;
    final upper = code.trim().toUpperCase();
    return supportedCurrencies.firstWhere(
      (c) => c.code.toUpperCase() == upper,
      orElse: () => defaultCurrency,
    );
  }

  /// Automatically resolves a currency matching the device Locale's country.
  static AppCurrency fromLocale(Locale? locale) {
    if (locale == null) return defaultCurrency;

    final countryCode = locale.countryCode?.toUpperCase();
    if (countryCode != null && countryCode.isNotEmpty) {
      switch (countryCode) {
        case 'IN':
          return fromCode('INR');
        case 'US':
          return fromCode('USD');
        case 'GB':
          return fromCode('GBP');
        case 'AE':
          return fromCode('AED');
        case 'SA':
          return fromCode('SAR');
        case 'CA':
          return fromCode('CAD');
        case 'AU':
          return fromCode('AUD');
        case 'SG':
          return fromCode('SGD');
        case 'JP':
          return fromCode('JPY');
        case 'KW':
          return fromCode('KWD');
        case 'QA':
          return fromCode('QAR');
        case 'OM':
          return fromCode('OMR');
        case 'BH':
          return fromCode('BHD');
        case 'MY':
          return fromCode('MYR');
        case 'CH':
          return fromCode('CHF');
        case 'CN':
          return fromCode('CNY');
        case 'NZ':
          return fromCode('NZD');
        case 'BR':
          return fromCode('BRL');
        case 'ZA':
          return fromCode('ZAR');
        case 'PH':
          return fromCode('PHP');
        case 'TH':
          return fromCode('THB');
        case 'ID':
          return fromCode('IDR');
        case 'PK':
          return fromCode('PKR');
        case 'BD':
          return fromCode('BDT');
        case 'LK':
          return fromCode('LKR');
        case 'NP':
          return fromCode('NPR');
        // Eurozone member states
        case 'DE':
        case 'FR':
        case 'IT':
        case 'ES':
        case 'NL':
        case 'BE':
        case 'AT':
        case 'IE':
        case 'PT':
        case 'FI':
        case 'GR':
        case 'CY':
        case 'EE':
        case 'LV':
        case 'LT':
        case 'LU':
        case 'MT':
        case 'SK':
        case 'SI':
        case 'HR':
          return fromCode('EUR');
      }
    }

    // Secondary fallback using intl NumberFormat simpleCurrency
    try {
      final format = NumberFormat.simpleCurrency(locale: locale.toString());
      final sym = format.currencySymbol;
      final matched = supportedCurrencies.firstWhere(
        (c) => c.symbol == sym || c.code == format.currencyName,
        orElse: () => AppCurrency(
          code: format.currencyName ?? 'LOC',
          symbol: sym,
          name: format.currencyName ?? 'Local Currency',
          country: locale.countryCode ?? 'Region',
          flag: '🌐',
        ),
      );
      return matched;
    } catch (_) {
      return defaultCurrency;
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppCurrency &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;
}
