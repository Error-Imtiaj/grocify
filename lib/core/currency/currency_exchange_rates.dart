class CurrencyExchangeRates {
  const CurrencyExchangeRates({
    required this.baseCode,
    required this.rates,
    required this.updatedAt,
    required this.nextUpdateAt,
  });

  final String baseCode;
  final Map<String, double> rates;
  final DateTime updatedAt;
  final DateTime nextUpdateAt;

  bool get isExpired => DateTime.now().isAfter(nextUpdateAt);

  double convert({
    required double amount,
    required String from,
    required String to,
  }) {
    if (from == to) return amount;

    final fromRate = rates[from.toUpperCase()];
    final toRate = rates[to.toUpperCase()];

    if (fromRate == null || toRate == null || fromRate <= 0) {
      throw StateError('Exchange rate unavailable for $from or $to.');
    }

    // Rates are expressed relative to USD.
    return (amount / fromRate) * toRate;
  }
}