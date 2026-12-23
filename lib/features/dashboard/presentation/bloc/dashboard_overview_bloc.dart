import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/core/settings/app_currency.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';

import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_lists.dart';

import 'dashboard_overview_event.dart';
import 'dashboard_overview_state.dart';

class DashboardOverviewBloc
    extends Bloc<DashboardOverviewEvent, DashboardOverviewState> {
  DashboardOverviewBloc({
    required GetShoppingLists getShoppingLists,
    required GetShoppingTotals getShoppingTotals,
    required AppSettingsBloc appSettingsBloc,
  }) : _getShoppingLists = getShoppingLists,
       _getShoppingTotals = getShoppingTotals,
       _appSettingsBloc = appSettingsBloc,
       super(const DashboardOverviewState()) {
    on<LoadDashboardOverview>(_onLoad);
    on<RefreshDashboardOverview>(_onLoad);

    _lastSettings = appSettingsBloc.state;

    // Automatically refresh dashboard when display currency
    // or exchange rates change.
    _settingsSubscription = appSettingsBloc.stream.listen(_onSettingsChanged);
  }

  final GetShoppingLists _getShoppingLists;
  final GetShoppingTotals _getShoppingTotals;
  final AppSettingsBloc _appSettingsBloc;

  late AppSettingsState _lastSettings;
  StreamSubscription<AppSettingsState>? _settingsSubscription;

  void _onSettingsChanged(AppSettingsState currentSettings) {
    if (isClosed) return;

    final currencyChanged =
        _lastSettings.currencyCode != currentSettings.currencyCode;

    final ratesChanged = !_sameRates(
      _lastSettings.exchangeRates,
      currentSettings.exchangeRates,
    );

    _lastSettings = currentSettings;

    if (currencyChanged || ratesChanged) {
      add(const RefreshDashboardOverview());
    }
  }

  bool _sameRates(Map<String, double> first, Map<String, double> second) {
    if (identical(first, second)) return true;
    if (first.length != second.length) return false;

    for (final entry in first.entries) {
      if (second[entry.key] != entry.value) return false;
    }

    return true;
  }

  Future<void> _onLoad(
    DashboardOverviewEvent event,
    Emitter<DashboardOverviewState> emit,
  ) async {
    emit(
      state.copyWith(status: DashboardOverviewStatus.loading, clearError: true),
    );

    try {
      // Wait until the initial cached-rate/network loading finishes.
      if (_appSettingsBloc.state.isLoadingRates) {
        await _appSettingsBloc.stream.firstWhere(
          (settings) => !settings.isLoadingRates,
        );
      }

      // Always read the latest settings after waiting.
      final settings = _appSettingsBloc.state;
      final displayCurrency = settings.selectedCurrency;

      final activeLists = await _getShoppingLists.getActive();

      final overviews = await Future.wait(
        activeLists.map((list) async {
          final totals = await _getShoppingTotals(list.id);

          final sourceCurrency = AppCurrency.fromCode(list.currencyCode);

          final convertedTotal = settings.convertMinorUnits(
            amountMinor: totals.estimatedTotalMinor,
            fromCurrency: sourceCurrency.code,
            toCurrency: displayCurrency.code,
            fromDecimalDigits: sourceCurrency.decimalDigits,
            toDecimalDigits: displayCurrency.decimalDigits,
          );

          return DashboardListOverview(
            list: list,
            totals: totals,
            convertedEstimatedTotalMinor: convertedTotal,
            displayCurrencyCode: displayCurrency.code,
          );
        }),
      );

      final sortedLists = [...overviews]
        ..sort((a, b) => b.list.updatedAt.compareTo(a.list.updatedAt));

      final totalItems = overviews.fold<int>(
        0,
        (sum, item) => sum + item.totals.itemCount,
      );

      final purchasedItems = overviews.fold<int>(
        0,
        (sum, item) => sum + item.totals.purchasedCount,
      );

      final estimatedTotal = overviews.fold<int>(
        0,
        (sum, item) => sum + item.convertedEstimatedTotalMinor,
      );

      emit(
        DashboardOverviewState(
          status: DashboardOverviewStatus.success,
          recentLists: sortedLists.take(3).toList(),
          activeListCount: activeLists.length,
          totalItemCount: totalItems,
          purchasedItemCount: purchasedItems,
          estimatedTotalMinor: estimatedTotal,
          estimatedTotalCurrencyCode: displayCurrency.code,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: DashboardOverviewStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _settingsSubscription?.cancel();
    return super.close();
  }
}
