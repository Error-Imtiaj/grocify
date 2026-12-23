
import 'package:intl/intl.dart';
import 'package:grocify/core/settings/app_currency.dart';

abstract final class CurrencyDisplayFormatter {
  /// Formats a stored integer minor-unit amount.
  ///
  /// Examples:
  /// USD, 9  -> $0.09
  /// BDT, 1000 -> ৳10.00
  /// JPY, 100 -> ¥100
  static String formatMinorUnits({
    required int minorUnits,
    required AppCurrency currency,
  }) {
    final amount = minorUnits / _minorUnitFactor(currency.decimalDigits);

    final formatter = NumberFormat.currency(
      locale: 'en',
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits,
    );

    return formatter.format(amount);
  }

  /// Formats a normal decimal amount entered by the user.
  static String formatAmount({
    required double amount,
    required AppCurrency currency,
  }) {
    final formatter = NumberFormat.currency(
      locale: 'en',
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits,
    );

    return formatter.format(amount);
  }

  /// Returns the currency field label.
  ///
  /// Example: Unit price (USD)
  static String unitPriceLabel(AppCurrency currency) {
    return 'Unit price (${currency.code})';
  }

  /// Converts a decimal price into integer minor units.
  static int toMinorUnits({
    required double amount,
    required AppCurrency currency,
  }) {
    return (amount * _minorUnitFactor(currency.decimalDigits)).round();
  }

  static int _minorUnitFactor(int decimalDigits) {
    var factor = 1;

    for (var i = 0; i < decimalDigits; i++) {
      factor *= 10;
    }

    return factor;
  }
}
