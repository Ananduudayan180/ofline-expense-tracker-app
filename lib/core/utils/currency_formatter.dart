import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static const String defaultSymbol = '₹';
  static String currentSymbol = defaultSymbol;

  static void setSymbol(String symbol) {
    if (symbol.isNotEmpty) {
      currentSymbol = symbol;
    }
  }

  static String format(
    double amount, {
    String? symbol,
    bool includeSign = false,
  }) {
    final s = symbol ?? currentSymbol;
    final formatter = NumberFormat('#,##0.00');
    final formatted = formatter.format(amount.abs());
    final sign = includeSign ? (amount < 0 ? '-' : '+') : '';
    return '$sign$s$formatted';
  }

  static String formatCompact(double amount, {String? symbol}) {
    final s = symbol ?? currentSymbol;
    final formatter = NumberFormat('#,##0');
    return '$s${formatter.format(amount.abs())}';
  }
}
