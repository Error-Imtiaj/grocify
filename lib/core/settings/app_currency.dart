
class AppCurrency {
  const AppCurrency({
    required this.code,
    required this.name,
    required this.symbol,
    required this.decimalDigits,
  });

  final String code;
  final String name;
  final String symbol;
  final int decimalDigits;

  static const List<AppCurrency> supportedCurrencies = [
    AppCurrency(
      code: 'BDT',
      name: 'Bangladeshi Taka',
      symbol: '৳',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'PKR',
      name: 'Pakistani Rupee',
      symbol: '₨',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'INR',
      name: 'Indian Rupee',
      symbol: '₹',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'AUD',
      name: 'Australian Dollar',
      symbol: 'A\$',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'CAD',
      name: 'Canadian Dollar',
      symbol: 'C\$',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'USD',
      name: 'US Dollar',
      symbol: '\$',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'EUR',
      name: 'Euro',
      symbol: '€',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'GBP',
      name: 'British Pound',
      symbol: '£',
      decimalDigits: 2,
    ),
    AppCurrency(
      code: 'JPY',
      name: 'Japanese Yen',
      symbol: '¥',
      decimalDigits: 0,
    ),
    AppCurrency(
      code: 'SAR',
      name: 'Saudi Riyal',
      symbol: 'ر.س',
      decimalDigits: 2,
    ),
  ];

  static AppCurrency fromCode(String code) {
    return supportedCurrencies.firstWhere(
      (currency) => currency.code == code,
      orElse: () => supportedCurrencies.first,
    );
  }
}
