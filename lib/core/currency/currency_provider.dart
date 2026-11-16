import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../database/hive_service.dart';
import '../utils/currency_formatter.dart';
import 'app_currency.dart';

class CurrencyState {
  final AppCurrency currency;
  final bool isAutoDetected;
  final AppCurrency deviceCurrency;

  const CurrencyState({
    required this.currency,
    required this.isAutoDetected,
    required this.deviceCurrency,
  });

  CurrencyState copyWith({
    AppCurrency? currency,
    bool? isAutoDetected,
    AppCurrency? deviceCurrency,
  }) {
    return CurrencyState(
      currency: currency ?? this.currency,
      isAutoDetected: isAutoDetected ?? this.isAutoDetected,
      deviceCurrency: deviceCurrency ?? this.deviceCurrency,
    );
  }
}

class CurrencyNotifier extends Notifier<CurrencyState> {
  static const String _currencyCodeKey = 'app_currency_code';
  static const String _isAutoKey = 'app_currency_is_auto';

  @override
  CurrencyState build() {
    final device = AppCurrency.fromLocale(PlatformDispatcher.instance.locale);
    AppCurrency current = device;
    bool isAuto = true;

    try {
      if (Hive.isBoxOpen(HiveService.settingsBoxName)) {
        final box = HiveService.settingsBox;
        final savedIsAuto = box.get(_isAutoKey);
        final savedCode = box.get(_currencyCodeKey);

        if (savedIsAuto == false && savedCode is String) {
          current = AppCurrency.fromCode(savedCode);
          isAuto = false;
        } else if (savedIsAuto == true) {
          current = device;
          isAuto = true;
        }
      }
    } catch (_) {}

    CurrencyFormatter.setSymbol(current.symbol);

    return CurrencyState(
      currency: current,
      isAutoDetected: isAuto,
      deviceCurrency: device,
    );
  }

  Future<void> selectCurrency(AppCurrency newCurrency) async {
    state = state.copyWith(currency: newCurrency, isAutoDetected: false);
    CurrencyFormatter.setSymbol(newCurrency.symbol);

    try {
      if (Hive.isBoxOpen(HiveService.settingsBoxName)) {
        final box = HiveService.settingsBox;
        await box.put(_currencyCodeKey, newCurrency.code);
        await box.put(_isAutoKey, false);
      }
    } catch (_) {}
  }

  Future<void> enableAutoDetect() async {
    final device = AppCurrency.fromLocale(PlatformDispatcher.instance.locale);
    state = state.copyWith(
      currency: device,
      isAutoDetected: true,
      deviceCurrency: device,
    );
    CurrencyFormatter.setSymbol(device.symbol);

    try {
      if (Hive.isBoxOpen(HiveService.settingsBoxName)) {
        final box = HiveService.settingsBox;
        await box.put(_currencyCodeKey, device.code);
        await box.put(_isAutoKey, true);
      }
    } catch (_) {}
  }
}

final currencyProvider = NotifierProvider<CurrencyNotifier, CurrencyState>(
  CurrencyNotifier.new,
);

final currencySymbolProvider = Provider<String>((ref) {
  return ref.watch(currencyProvider).currency.symbol;
});
