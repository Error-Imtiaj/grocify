
import 'package:flutter/material.dart';

import '../app_currency.dart';

class AppSettingsState {
  const AppSettingsState({
    this.currencyCode = 'BDT',
    this.themeMode = ThemeMode.system,
  });

  final String currencyCode;
  final ThemeMode themeMode;

  AppCurrency get selectedCurrency =>
      AppCurrency.fromCode(currencyCode);

  bool get isDarkMode => themeMode == ThemeMode.dark;

  AppSettingsState copyWith({
    String? currencyCode,
    ThemeMode? themeMode,
  }) {
    return AppSettingsState(
      currencyCode: currencyCode ?? this.currencyCode,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
