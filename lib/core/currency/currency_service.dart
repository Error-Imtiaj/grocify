
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'currency_exchange_rates.dart';

class CurrencyExchangeService {
  CurrencyExchangeService({
    required Dio dio,
    required SharedPreferences preferences,
  })  : _dio = dio,
        _preferences = preferences;

  final Dio _dio;
  final SharedPreferences _preferences;

  static const String _ratesKey = 'currency_exchange_rates_usd';
  static const String _updatedAtKey = 'currency_rates_updated_at';
  static const String _nextUpdateAtKey = 'currency_rates_next_update';

  static const Duration refreshInterval = Duration(days: 7);

  Future<CurrencyExchangeRates?> loadCachedRates() async {
    try {
      final rawRates = _preferences.getString(_ratesKey);
      final updatedAtMillis = _preferences.getInt(_updatedAtKey);

      if (rawRates == null || updatedAtMillis == null) {
        return null;
      }

      final decoded = jsonDecode(rawRates) as Map<String, dynamic>;

      final rates = decoded.map(
        (key, value) => MapEntry(
          key.toUpperCase(),
          (value as num).toDouble(),
        ),
      );

      final updatedAt = DateTime.fromMillisecondsSinceEpoch(
        updatedAtMillis,
      );

      final nextUpdateMillis = _preferences.getInt(_nextUpdateAtKey);

      return CurrencyExchangeRates(
        baseCode: 'USD',
        rates: rates,
        updatedAt: updatedAt,
        nextUpdateAt: nextUpdateMillis == null
            ? updatedAt.add(refreshInterval)
            : DateTime.fromMillisecondsSinceEpoch(nextUpdateMillis),
      );
    } catch (_) {
      // Invalid cache must never prevent the app from opening.
      return null;
    }
  }

  Future<CurrencyExchangeRates?> refreshIfStale({
    CurrencyExchangeRates? currentRates,
    bool forceRefresh = false,
  }) async {
    final cachedRates = currentRates ?? await loadCachedRates();

    if (!forceRefresh &&
        cachedRates != null &&
        !cachedRates.isExpired) {
      return cachedRates;
    }

    try {
      final response = await _dio.get(
        'https://open.er-api.com/v6/latest/USD',
        options: Options(
          receiveTimeout: const Duration(seconds: 12),
          sendTimeout: const Duration(seconds: 12),
        ),
      );

      final data = response.data as Map<String, dynamic>;

      if (data['result'] != 'success') {
        return cachedRates;
      }

      final rawRates = data['rates'] as Map<String, dynamic>;

      final rates = rawRates.map(
        (key, value) => MapEntry(
          key.toUpperCase(),
          (value as num).toDouble(),
        ),
      );

      final now = DateTime.now();
      final nextUpdateAt = now.add(refreshInterval);

      final result = CurrencyExchangeRates(
        baseCode: 'USD',
        rates: rates,
        updatedAt: now,
        nextUpdateAt: nextUpdateAt,
      );

      // Save the new cache only after a successful response.
      await _preferences.setString(
        _ratesKey,
        jsonEncode(rates),
      );

      await _preferences.setInt(
        _updatedAtKey,
        now.millisecondsSinceEpoch,
      );

      await _preferences.setInt(
        _nextUpdateAtKey,
        nextUpdateAt.millisecondsSinceEpoch,
      );

      return result;
    } catch (_) {
      // Keep the previous cache. Never expose network errors to the UI.
      return cachedRates;
    }
  }
}
