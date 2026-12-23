import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/currency/currency_service.dart';
import 'package:grocify/core/settings/app_currency.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_setting_event.dart';
import 'app_setting_state.dart';

class AppSettingsBloc extends Bloc<AppSettingsEvent, AppSettingsState> {
  AppSettingsBloc({
    required SharedPreferences preferences,
    required CurrencyExchangeService currencyExchangeService,
  }) : _preferences = preferences,
       _currencyExchangeService = currencyExchangeService,
       super(
         AppSettingsState(
           currencyCode: AppCurrency.fromCode(
             preferences.getString('selected_currency') ?? 'BDT',
           ).code,
           themeMode: _readThemeMode(preferences),
           isLoadingRates: true,
         ),
       ) {
    on<CurrencyChanged>(_onCurrencyChanged);
    on<CurrencyRatesRequested>(_onCurrencyRatesRequested);
    on<ThemeChanged>(_onThemeChanged);
    on<ThemeToggled>(_onThemeToggled);

    // Start loading cached rates as soon as the BLoC is created.
    add(const CurrencyRatesRequested());
  }

  final SharedPreferences _preferences;
  final CurrencyExchangeService _currencyExchangeService;

  bool _isRefreshingRates = false;

  static ThemeMode _readThemeMode(SharedPreferences preferences) {
    final savedTheme = preferences.getString('selected_theme_mode');

    return switch (savedTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  String _themeModeToString(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }

  Future<void> _onCurrencyChanged(
    CurrencyChanged event,
    Emitter<AppSettingsState> emit,
  ) async {
    final newCode = AppCurrency.fromCode(event.currencyCode).code;

    if (state.currencyCode == newCode) return;

    await _preferences.setString('selected_currency', newCode);

    emit(state.copyWith(currencyCode: newCode));

    // If rates are not available yet, request them.
    if (!state.hasExchangeRates && !state.isLoadingRates) {
      add(const CurrencyRatesRequested());
    }
  }

  Future<void> _onCurrencyRatesRequested(
    CurrencyRatesRequested event,
    Emitter<AppSettingsState> emit,
  ) async {
    if (_isRefreshingRates) return;

    _isRefreshingRates = true;

    emit(state.copyWith(isLoadingRates: true, clearRatesError: true));

    try {
      // Load cached rates first so the app can convert without
      // waiting for the network when a valid cache exists.
      final cachedRates = await _currencyExchangeService.loadCachedRates();

      if (cachedRates != null) {
        emit(
          state.copyWith(
            exchangeRates: cachedRates.rates,
            ratesUpdatedAt: cachedRates.updatedAt,
            ratesNextUpdateAt: cachedRates.nextUpdateAt,
            isLoadingRates: false,
            clearRatesError: true,
          ),
        );
      }

      // Refresh only if rates are missing, expired, or explicitly
      // requested with forceRefresh.
      final refreshedRates = await _currencyExchangeService.refreshIfStale(
        currentRates: cachedRates,
        forceRefresh: event.forceRefresh,
      );

      if (refreshedRates != null) {
        final hasNewRates =
            cachedRates == null ||
            refreshedRates.updatedAt != cachedRates.updatedAt;

        if (hasNewRates) {
          emit(
            state.copyWith(
              exchangeRates: refreshedRates.rates,
              ratesUpdatedAt: refreshedRates.updatedAt,
              ratesNextUpdateAt: refreshedRates.nextUpdateAt,
              isLoadingRates: false,
              clearRatesError: true,
            ),
          );
        } else if (state.isLoadingRates) {
          emit(state.copyWith(isLoadingRates: false));
        }
      } else {
        emit(
          state.copyWith(
            isLoadingRates: false,
            ratesError: 'Exchange rates are not available yet.',
          ),
        );
      }
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingRates: false,
          ratesError: 'Unable to load exchange rates.',
        ),
      );
    } finally {
      _isRefreshingRates = false;
    }
  }

  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<AppSettingsState> emit,
  ) async {
    if (event.themeMode == state.themeMode) return;

    emit(state.copyWith(themeMode: event.themeMode));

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

    emit(state.copyWith(themeMode: newTheme));

    await _preferences.setString(
      'selected_theme_mode',
      _themeModeToString(newTheme),
    );
  }
}
