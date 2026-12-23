
import 'package:intl/intl.dart';
import 'package:grocify/core/settings/app_currency.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';

class ShoppingEditorCurrency {
  const ShoppingEditorCurrency._();

  static double convertAmount({
    required int amountMinor,
    required String fromCurrency,
    required AppSettingsState settings,
  }) {
    final source = AppCurrency.fromCode(fromCurrency);
    final target = settings.selectedCurrency;

    final sourceFactor = source.decimalDigits == 0 ? 1 : 100;
    final amount = amountMinor / sourceFactor;

    if (source.code == target.code) return amount;

    final sourceRate = settings.exchangeRates[source.code];
    final targetRate = settings.exchangeRates[target.code];

    if (sourceRate == null ||
        targetRate == null ||
        sourceRate <= 0 ||
        targetRate <= 0) {
      return amount;
    }

    return (amount / sourceRate) * targetRate;
  }

  static String formatPrice({
    required int amountMinor,
    required String fromCurrency,
    required AppSettingsState settings,
  }) {
    final source = AppCurrency.fromCode(fromCurrency);
    final target = settings.selectedCurrency;

    final ratesAvailable = source.code == target.code ||
        (settings.exchangeRates[source.code] != null &&
            settings.exchangeRates[target.code] != null);

    final displayCurrency = ratesAvailable ? target : source;

    final amount = ratesAvailable
        ? convertAmount(
            amountMinor: amountMinor,
            fromCurrency: fromCurrency,
            settings: settings,
          )
        : amountMinor / (source.decimalDigits == 0 ? 1 : 100);

    return NumberFormat.currency(
      name: displayCurrency.code,
      symbol: displayCurrency.symbol,
      decimalDigits: displayCurrency.decimalDigits,
    ).format(amount);
  }

  static String formatItemPrice({
    required int unitPriceMinor,
    required double quantity,
    required String fromCurrency,
    required AppSettingsState settings,
    required bool perUnit,
  }) {
    final amountMinor = perUnit
        ? unitPriceMinor
        : (unitPriceMinor * quantity).round();

    return formatPrice(
      amountMinor: amountMinor,
      fromCurrency: fromCurrency,
      settings: settings,
    );
  }

  static int toMinorUnits({
    required double amount,
    required String currencyCode,
  }) {
    final currency = AppCurrency.fromCode(currencyCode);
    final factor = currency.decimalDigits == 0 ? 1 : 100;

    return (amount * factor).round();
  }
}
