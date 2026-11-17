import 'dart:ui';

import 'package:intl/intl.dart';

/// ISO 4217 Currency representation with ISO 3166-1 country metadata and flags.
class AppCurrency {
  final String code; // ISO 4217 currency code (e.g. 'INR', 'USD', 'EUR')
  final String symbol; // Currency symbol (e.g. '₹', '$', '€')
  final String name; // Currency name (e.g. 'Indian Rupee')
  final String countryCode; // ISO 3166-1 alpha-2 country code (e.g. 'IN', 'US')
  final String country; // Country name (e.g. 'India')
  final String flag; // Country flag emoji (e.g. '🇮🇳')

  const AppCurrency({
    required this.code,
    required this.symbol,
    required this.name,
    required this.countryCode,
    required this.country,
    required this.flag,
  });

  static const AppCurrency defaultCurrency = AppCurrency(
    code: 'INR',
    symbol: '₹',
    name: 'Indian Rupee',
    countryCode: 'IN',
    country: 'India',
    flag: '🇮🇳',
  );

  /// Comprehensive ISO 4217 standard currency dataset
  static const List<AppCurrency> supportedCurrencies = [
    defaultCurrency,
    AppCurrency(
      code: 'USD',
      symbol: '\$',
      name: 'US Dollar',
      countryCode: 'US',
      country: 'United States',
      flag: '🇺🇸',
    ),
    AppCurrency(
      code: 'EUR',
      symbol: '€',
      name: 'Euro',
      countryCode: 'EU',
      country: 'Eurozone',
      flag: '🇪🇺',
    ),
    AppCurrency(
      code: 'GBP',
      symbol: '£',
      name: 'British Pound',
      countryCode: 'GB',
      country: 'United Kingdom',
      flag: '🇬🇧',
    ),
    AppCurrency(
      code: 'AED',
      symbol: 'AED',
      name: 'UAE Dirham',
      countryCode: 'AE',
      country: 'United Arab Emirates',
      flag: '🇦🇪',
    ),
    AppCurrency(
      code: 'SAR',
      symbol: 'SAR',
      name: 'Saudi Riyal',
      countryCode: 'SA',
      country: 'Saudi Arabia',
      flag: '🇸🇦',
    ),
    AppCurrency(
      code: 'QAR',
      symbol: 'QR',
      name: 'Qatari Riyal',
      countryCode: 'QA',
      country: 'Qatar',
      flag: '🇶🇦',
    ),
    AppCurrency(
      code: 'KWD',
      symbol: 'KD',
      name: 'Kuwaiti Dinar',
      countryCode: 'KW',
      country: 'Kuwait',
      flag: '🇰🇼',
    ),
    AppCurrency(
      code: 'OMR',
      symbol: 'OMR',
      name: 'Omani Rial',
      countryCode: 'OM',
      country: 'Oman',
      flag: '🇴🇲',
    ),
    AppCurrency(
      code: 'BHD',
      symbol: 'BD',
      name: 'Bahraini Dinar',
      countryCode: 'BH',
      country: 'Bahrain',
      flag: '🇧🇭',
    ),
    AppCurrency(
      code: 'CAD',
      symbol: 'CA\$',
      name: 'Canadian Dollar',
      countryCode: 'CA',
      country: 'Canada',
      flag: '🇨🇦',
    ),
    AppCurrency(
      code: 'AUD',
      symbol: 'A\$',
      name: 'Australian Dollar',
      countryCode: 'AU',
      country: 'Australia',
      flag: '🇦🇺',
    ),
    AppCurrency(
      code: 'SGD',
      symbol: 'S\$',
      name: 'Singapore Dollar',
      countryCode: 'SG',
      country: 'Singapore',
      flag: '🇸🇬',
    ),
    AppCurrency(
      code: 'JPY',
      symbol: '¥',
      name: 'Japanese Yen',
      countryCode: 'JP',
      country: 'Japan',
      flag: '🇯🇵',
    ),
    AppCurrency(
      code: 'CNY',
      symbol: '¥',
      name: 'Chinese Yuan',
      countryCode: 'CN',
      country: 'China',
      flag: '🇨🇳',
    ),
    AppCurrency(
      code: 'CHF',
      symbol: 'CHF',
      name: 'Swiss Franc',
      countryCode: 'CH',
      country: 'Switzerland',
      flag: '🇨🇭',
    ),
    AppCurrency(
      code: 'MYR',
      symbol: 'RM',
      name: 'Malaysian Ringgit',
      countryCode: 'MY',
      country: 'Malaysia',
      flag: '🇲🇾',
    ),
    AppCurrency(
      code: 'NZD',
      symbol: 'NZ\$',
      name: 'New Zealand Dollar',
      countryCode: 'NZ',
      country: 'New Zealand',
      flag: '🇳🇿',
    ),
    AppCurrency(
      code: 'THB',
      symbol: '฿',
      name: 'Thai Baht',
      countryCode: 'TH',
      country: 'Thailand',
      flag: '🇹🇭',
    ),
    AppCurrency(
      code: 'IDR',
      symbol: 'Rp',
      name: 'Indonesian Rupiah',
      countryCode: 'ID',
      country: 'Indonesia',
      flag: '🇮🇩',
    ),
    AppCurrency(
      code: 'PHP',
      symbol: '₱',
      name: 'Philippine Peso',
      countryCode: 'PH',
      country: 'Philippines',
      flag: '🇵🇭',
    ),
    AppCurrency(
      code: 'VND',
      symbol: '₫',
      name: 'Vietnamese Dong',
      countryCode: 'VN',
      country: 'Vietnam',
      flag: '🇻🇳',
    ),
    AppCurrency(
      code: 'KRW',
      symbol: '₩',
      name: 'South Korean Won',
      countryCode: 'KR',
      country: 'South Korea',
      flag: '🇰🇷',
    ),
    AppCurrency(
      code: 'BRL',
      symbol: 'R\$',
      name: 'Brazilian Real',
      countryCode: 'BR',
      country: 'Brazil',
      flag: '🇧🇷',
    ),
    AppCurrency(
      code: 'ZAR',
      symbol: 'R',
      name: 'South African Rand',
      countryCode: 'ZA',
      country: 'South Africa',
      flag: '🇿🇦',
    ),
    AppCurrency(
      code: 'TRY',
      symbol: '₺',
      name: 'Turkish Lira',
      countryCode: 'TR',
      country: 'Turkey',
      flag: '🇹🇷',
    ),
    AppCurrency(
      code: 'RUB',
      symbol: '₽',
      name: 'Russian Ruble',
      countryCode: 'RU',
      country: 'Russia',
      flag: '🇷🇺',
    ),
    AppCurrency(
      code: 'MXN',
      symbol: 'Mex\$',
      name: 'Mexican Peso',
      countryCode: 'MX',
      country: 'Mexico',
      flag: '🇲🇽',
    ),
    AppCurrency(
      code: 'PKR',
      symbol: 'Rs',
      name: 'Pakistani Rupee',
      countryCode: 'PK',
      country: 'Pakistan',
      flag: '🇵🇰',
    ),
    AppCurrency(
      code: 'BDT',
      symbol: '৳',
      name: 'Bangladeshi Taka',
      countryCode: 'BD',
      country: 'Bangladesh',
      flag: '🇧🇩',
    ),
    AppCurrency(
      code: 'LKR',
      symbol: 'Rs',
      name: 'Sri Lankan Rupee',
      countryCode: 'LK',
      country: 'Sri Lanka',
      flag: '🇱🇰',
    ),
    AppCurrency(
      code: 'NPR',
      symbol: 'रू',
      name: 'Nepalese Rupee',
      countryCode: 'NP',
      country: 'Nepal',
      flag: '🇳🇵',
    ),
    AppCurrency(
      code: 'EGP',
      symbol: 'E£',
      name: 'Egyptian Pound',
      countryCode: 'EG',
      country: 'Egypt',
      flag: '🇪🇬',
    ),
    AppCurrency(
      code: 'NGN',
      symbol: '₦',
      name: 'Nigerian Naira',
      countryCode: 'NG',
      country: 'Nigeria',
      flag: '🇳🇬',
    ),
    AppCurrency(
      code: 'KES',
      symbol: 'KSh',
      name: 'Kenyan Shilling',
      countryCode: 'KE',
      country: 'Kenya',
      flag: '🇰🇪',
    ),
    AppCurrency(
      code: 'GHS',
      symbol: 'GH₵',
      name: 'Ghanaian Cedi',
      countryCode: 'GH',
      country: 'Ghana',
      flag: '🇬🇭',
    ),
    AppCurrency(
      code: 'MAD',
      symbol: 'MAD',
      name: 'Moroccan Dirham',
      countryCode: 'MA',
      country: 'Morocco',
      flag: '🇲🇦',
    ),
    AppCurrency(
      code: 'DZD',
      symbol: 'DA',
      name: 'Algerian Dinar',
      countryCode: 'DZ',
      country: 'Algeria',
      flag: '🇩🇿',
    ),
    AppCurrency(
      code: 'JOD',
      symbol: 'JD',
      name: 'Jordanian Dinar',
      countryCode: 'JO',
      country: 'Jordan',
      flag: '🇯🇴',
    ),
    AppCurrency(
      code: 'ILS',
      symbol: '₪',
      name: 'Israeli Shekel',
      countryCode: 'IL',
      country: 'Israel',
      flag: '🇮🇱',
    ),
    AppCurrency(
      code: 'ARS',
      symbol: 'AR\$',
      name: 'Argentine Peso',
      countryCode: 'AR',
      country: 'Argentina',
      flag: '🇦🇷',
    ),
    AppCurrency(
      code: 'CLP',
      symbol: 'CL\$',
      name: 'Chilean Peso',
      countryCode: 'CL',
      country: 'Chile',
      flag: '🇨🇱',
    ),
    AppCurrency(
      code: 'COP',
      symbol: 'COL\$',
      name: 'Colombian Peso',
      countryCode: 'CO',
      country: 'Colombia',
      flag: '🇨🇴',
    ),
    AppCurrency(
      code: 'PEN',
      symbol: 'S/',
      name: 'Peruvian Sol',
      countryCode: 'PE',
      country: 'Peru',
      flag: '🇵🇪',
    ),
    AppCurrency(
      code: 'HKD',
      symbol: 'HK\$',
      name: 'Hong Kong Dollar',
      countryCode: 'HK',
      country: 'Hong Kong',
      flag: '🇭🇰',
    ),
    AppCurrency(
      code: 'TWD',
      symbol: 'NT\$',
      name: 'New Taiwan Dollar',
      countryCode: 'TW',
      country: 'Taiwan',
      flag: '🇹🇼',
    ),
    AppCurrency(
      code: 'SEK',
      symbol: 'kr',
      name: 'Swedish Krona',
      countryCode: 'SE',
      country: 'Sweden',
      flag: '🇸🇪',
    ),
    AppCurrency(
      code: 'NOK',
      symbol: 'kr',
      name: 'Norwegian Krone',
      countryCode: 'NO',
      country: 'Norway',
      flag: '🇳🇴',
    ),
    AppCurrency(
      code: 'DKK',
      symbol: 'kr',
      name: 'Danish Krone',
      countryCode: 'DK',
      country: 'Denmark',
      flag: '🇩🇰',
    ),
    AppCurrency(
      code: 'PLN',
      symbol: 'zł',
      name: 'Polish Zloty',
      countryCode: 'PL',
      country: 'Poland',
      flag: '🇵🇱',
    ),
    AppCurrency(
      code: 'CZK',
      symbol: 'Kč',
      name: 'Czech Koruna',
      countryCode: 'CZ',
      country: 'Czech Republic',
      flag: '🇨🇿',
    ),
    AppCurrency(
      code: 'HUF',
      symbol: 'Ft',
      name: 'Hungarian Forint',
      countryCode: 'HU',
      country: 'Hungary',
      flag: '🇭🇺',
    ),
    AppCurrency(
      code: 'RON',
      symbol: 'lei',
      name: 'Romanian Leu',
      countryCode: 'RO',
      country: 'Romania',
      flag: '🇷🇴',
    ),
    AppCurrency(
      code: 'BGN',
      symbol: 'лв',
      name: 'Bulgarian Lev',
      countryCode: 'BG',
      country: 'Bulgaria',
      flag: '🇧🇬',
    ),
    AppCurrency(
      code: 'ISK',
      symbol: 'kr',
      name: 'Icelandic Krona',
      countryCode: 'IS',
      country: 'Iceland',
      flag: '🇮🇸',
    ),
    AppCurrency(
      code: 'RSD',
      symbol: 'дин',
      name: 'Serbian Dinar',
      countryCode: 'RS',
      country: 'Serbia',
      flag: '🇷🇸',
    ),
    AppCurrency(
      code: 'UAH',
      symbol: '₴',
      name: 'Ukrainian Hryvnia',
      countryCode: 'UA',
      country: 'Ukraine',
      flag: '🇺🇦',
    ),
    AppCurrency(
      code: 'KZT',
      symbol: '₸',
      name: 'Kazakhstani Tenge',
      countryCode: 'KZ',
      country: 'Kazakhstan',
      flag: '🇰🇿',
    ),
    AppCurrency(
      code: 'IQD',
      symbol: 'IQD',
      name: 'Iraqi Dinar',
      countryCode: 'IQ',
      country: 'Iraq',
      flag: '🇮🇶',
    ),
  ];

  static const Set<String> _eurozoneCountries = {
    'DE',
    'FR',
    'IT',
    'ES',
    'NL',
    'BE',
    'AT',
    'IE',
    'PT',
    'FI',
    'GR',
    'CY',
    'EE',
    'LV',
    'LT',
    'LU',
    'MT',
    'SK',
    'SI',
    'HR',
  };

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
      if (_eurozoneCountries.contains(countryCode)) {
        return fromCode('EUR');
      }

      final match = supportedCurrencies.where(
        (c) => c.countryCode.toUpperCase() == countryCode,
      );
      if (match.isNotEmpty) {
        return match.first;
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
          countryCode: locale.countryCode ?? 'UN',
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
