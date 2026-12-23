
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_event.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_currency.dart';

class AppSettingsBloc
    extends Bloc<AppSettingsEvent, AppSettingsState> {
  AppSettingsBloc({
    required SharedPreferences preferences,
  })  : _preferences = preferences,
        super(
          AppSettingsState(
            currencyCode: AppCurrency.fromCode(
              preferences.getString('selected_currency') ?? 'BDT',
            ).code,
            themeMode: _readThemeMode(preferences),
          ),
        ) {
    on<CurrencyChanged>(_onCurrencyChanged);
    on<ThemeChanged>(_onThemeChanged);
    on<ThemeToggled>(_onThemeToggled);
  }

  final SharedPreferences _preferences;

  static ThemeMode _readThemeMode(SharedPreferences preferences) {
    final savedTheme = preferences.getString('selected_theme_mode');

    return switch (savedTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> _onCurrencyChanged(
    CurrencyChanged event,
    Emitter<AppSettingsState> emit,
  ) async {
    final currency = AppCurrency.fromCode(event.currencyCode);

    if (currency.code == state.currencyCode) return;

    emit(
      state.copyWith(currencyCode: currency.code),
    );

    await _preferences.setString(
      'selected_currency',
      currency.code,
    );
  }

  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<AppSettingsState> emit,
  ) async {
    if (event.themeMode == state.themeMode) return;

    emit(
      state.copyWith(themeMode: event.themeMode),
    );

    await _preferences.setString(
      'selected_theme_mode',
      _themeModeToString(event.themeMode),
    );
  }

  Future<void> _onThemeToggled(
    ThemeToggled event,
    Emitter<AppSettingsState> emit,
  ) async {
    final newTheme = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;

    emit(
      state.copyWith(themeMode: newTheme),
    );

    await _preferences.setString(
      'selected_theme_mode',
      _themeModeToString(newTheme),
    );
  }

  String _themeModeToString(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }
}
