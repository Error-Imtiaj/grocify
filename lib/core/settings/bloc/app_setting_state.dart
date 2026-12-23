
import 'package:flutter/material.dart';

import '../app_currency.dart';

class AppSettingsState {
  const AppSettingsState({
    this.currencyCode = 'BDT',
    this.themeMode = ThemeMode.system,
    this.exchangeRates = const {},
    this.ratesUpdatedAt,
    this.ratesNextUpdateAt,
    this.isLoadingRates = false,
    this.ratesError,
  });

  final String currencyCode;
  final ThemeMode themeMode;

  /// Exchange rates stored relative to USD.
  ///
  /// Example:
  /// USD: 1.0
  /// BDT: 122.0
  /// EUR: 0.92
  final Map<String, double> exchangeRates;

  /// Last successful exchange-rate update.
  final DateTime? ratesUpdatedAt;

  /// Next scheduled exchange-rate refresh.
  final DateTime? ratesNextUpdateAt;

  /// Kept for compatibility with existing UI.
  final bool isLoadingRates;

  /// Kept for compatibility with existing UI.
  final String? ratesError;

  AppCurrency get selectedCurrency =>
      AppCurrency.fromCode(currencyCode);

  bool get isDarkMode => themeMode == ThemeMode.dark;

  bool get hasExchangeRates => exchangeRates.isNotEmpty;

  bool get hasExpiredRates =>
      ratesNextUpdateAt == null ||
      DateTime.now().isAfter(ratesNextUpdateAt!);

  /// Returns true when cached rates are available for a currency.
  bool supportsCurrency(String code) {
    return exchangeRates.containsKey(code.toUpperCase());
  }

  /// Converts an amount using cached rates.
  ///
  /// No API request is made here. This works offline as long as
  /// the required rates are already cached.
  double convertAmount({
    required double amount,
    required String fromCurrency,
    required String toCurrency,
  }) {
    final from = fromCurrency.toUpperCase();
    final to = toCurrency.toUpperCase();

    if (from == to) return amount;

    final fromRate = exchangeRates[from];
    final toRate = exchangeRates[to];

    if (fromRate == null ||
        toRate == null ||
        fromRate <= 0 ||
        toRate <= 0) {
      throw StateError(
        'Cached exchange rate unavailable for $from or $to.',
      );
    }

    // Rates are relative to USD.
    return (amount / fromRate) * toRate;
  }

  /// Converts a price stored in minor currency units.
  ///
  /// Example:
  /// BDT 100.50 = 10050 minor units.
  /// JPY 100 = 100 minor units because JPY has no decimals.
  ///
  /// The returned value is in the target currency's minor units.
  int convertMinorUnits({
    required int amountMinor,
    required String fromCurrency,
    required String toCurrency,
    required int fromDecimalDigits,
    required int toDecimalDigits,
  }) {
    final from = fromCurrency.toUpperCase();
    final to = toCurrency.toUpperCase();

    if (from == to) return amountMinor;

    final fromFactor = _factor(fromDecimalDigits);
    final toFactor = _factor(toDecimalDigits);

    final amountMajor = amountMinor / fromFactor;

    final convertedMajor = convertAmount(
      amount: amountMajor,
      fromCurrency: from,
      toCurrency: to,
    );

    return (convertedMajor * toFactor).round();
  }

  int _factor(int decimalDigits) {
    if (decimalDigits < 0) {
      throw ArgumentError.value(
        decimalDigits,
        'decimalDigits',
        'Cannot be negative.',
      );
    }

    var factor = 1;

    for (var index = 0; index < decimalDigits; index++) {
      factor *= 10;
    }

    return factor;
  }

  AppSettingsState copyWith({
    String? currencyCode,
    ThemeMode? themeMode,
    Map<String, double>? exchangeRates,
    DateTime? ratesUpdatedAt,
    DateTime? ratesNextUpdateAt,
    bool? isLoadingRates,
    String? ratesError,
    bool clearRatesError = false,
    bool clearRatesUpdatedAt = false,
    bool clearRatesNextUpdateAt = false,
  }) {
    return AppSettingsState(
      currencyCode: currencyCode ?? this.currencyCode,
      themeMode: themeMode ?? this.themeMode,
      exchangeRates: exchangeRates ?? this.exchangeRates,
      ratesUpdatedAt: clearRatesUpdatedAt
          ? null
          : ratesUpdatedAt ?? this.ratesUpdatedAt,
      ratesNextUpdateAt: clearRatesNextUpdateAt
          ? null
          : ratesNextUpdateAt ?? this.ratesNextUpdateAt,
      isLoadingRates: isLoadingRates ?? this.isLoadingRates,
      ratesError: clearRatesError
          ? null
          : ratesError ?? this.ratesError,
    );
  }
}
