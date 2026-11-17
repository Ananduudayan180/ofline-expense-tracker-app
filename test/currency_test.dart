import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expense_tracker/features/settings/domain/entities/app_currency.dart';
import 'package:expense_tracker/features/settings/presentation/providers/currency_provider.dart';
import 'package:expense_tracker/core/utils/currency_formatter.dart';

void main() {
  group('AppCurrency Entity & Locale Matching Tests', () {
    test('Default currency is INR with IN country code', () {
      expect(AppCurrency.defaultCurrency.code, 'INR');
      expect(AppCurrency.defaultCurrency.symbol, '₹');
      expect(AppCurrency.defaultCurrency.countryCode, 'IN');
      expect(AppCurrency.defaultCurrency.country, 'India');
      expect(AppCurrency.defaultCurrency.flag, '🇮🇳');
    });

    test('AppCurrency.fromCode resolves supported currencies correctly', () {
      expect(AppCurrency.fromCode('USD').symbol, '\$');
      expect(AppCurrency.fromCode('USD').countryCode, 'US');
      expect(AppCurrency.fromCode('EUR').symbol, '€');
      expect(AppCurrency.fromCode('GBP').symbol, '£');
      expect(AppCurrency.fromCode('AED').symbol, 'AED');
      expect(AppCurrency.fromCode('AED').countryCode, 'AE');
      expect(AppCurrency.fromCode('SAR').symbol, 'SAR');
      expect(AppCurrency.fromCode('inr').symbol, '₹');
      expect(AppCurrency.fromCode(null).symbol, '₹');
      expect(AppCurrency.fromCode('UNKNOWN').symbol, '₹');
    });

    test('AppCurrency.fromLocale resolves device countries correctly', () {
      expect(AppCurrency.fromLocale(const Locale('en', 'IN')).code, 'INR');
      expect(AppCurrency.fromLocale(const Locale('en', 'US')).code, 'USD');
      expect(AppCurrency.fromLocale(const Locale('en', 'GB')).code, 'GBP');
      expect(AppCurrency.fromLocale(const Locale('ar', 'AE')).code, 'AED');
      expect(AppCurrency.fromLocale(const Locale('de', 'DE')).code, 'EUR');
      expect(AppCurrency.fromLocale(const Locale('fr', 'FR')).code, 'EUR');
      expect(AppCurrency.fromLocale(const Locale('ja', 'JP')).code, 'JPY');
      expect(AppCurrency.fromLocale(null).code, 'INR');
    });
  });

  group('CurrencyFormatter Tests', () {
    test('Formats amount with custom symbol', () {
      expect(CurrencyFormatter.format(250.50, symbol: '\$'), '\$250.50');
      expect(CurrencyFormatter.format(1000.0, symbol: 'AED'), 'AED1,000.00');
      expect(CurrencyFormatter.format(50.0, symbol: '€'), '€50.00');
    });

    test('Format compact formats correctly', () {
      expect(CurrencyFormatter.formatCompact(1500, symbol: '\$'), '\$1,500');
      expect(CurrencyFormatter.formatCompact(500, symbol: '₹'), '₹500');
    });
  });

  group('Currency Notifier Tests', () {
    test('Can select custom currency and updates state', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      const usd = AppCurrency(
        code: 'USD',
        symbol: '\$',
        name: 'US Dollar',
        countryCode: 'US',
        country: 'United States',
        flag: '🇺🇸',
      );

      await container.read(currencyProvider.notifier).selectCurrency(usd);
      final state = container.read(currencyProvider);

      expect(state.currency.code, 'USD');
      expect(state.currency.countryCode, 'US');
      expect(state.currency.symbol, '\$');
      expect(state.isAutoDetected, false);
      expect(CurrencyFormatter.currentSymbol, '\$');
    });

    test('Enabling auto-detect sets isAutoDetected flag', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await container.read(currencyProvider.notifier).enableAutoDetect();
      final state = container.read(currencyProvider);

      expect(state.isAutoDetected, true);
    });
  });
}
