
import 'package:flutter/material.dart';

sealed class AppSettingsEvent {
  const AppSettingsEvent();
}

class CurrencyChanged extends AppSettingsEvent {
  const CurrencyChanged(this.currencyCode);

  final String currencyCode;
}

class ThemeChanged extends AppSettingsEvent {
  const ThemeChanged(this.themeMode);

  final ThemeMode themeMode;
}

class ThemeToggled extends AppSettingsEvent {
  const ThemeToggled();
}
