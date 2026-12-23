
import 'package:flutter/foundation.dart';

import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';

@immutable
class DashboardListOverview {
  const DashboardListOverview({
    required this.list,
    required this.totals,
    required this.convertedEstimatedTotalMinor,
    required this.displayCurrencyCode,
  });

  final ShoppingList list;
  final ShoppingTotals totals;

  /// Original list estimate converted to the selected display currency.
  final int convertedEstimatedTotalMinor;

  final String displayCurrencyCode;
}

enum DashboardOverviewStatus {
  initial,
  loading,
  success,
  failure,
}

@immutable
class DashboardOverviewState {
  const DashboardOverviewState({
    this.status = DashboardOverviewStatus.initial,
    this.recentLists = const [],
    this.activeListCount = 0,
    this.totalItemCount = 0,
    this.purchasedItemCount = 0,
    this.estimatedTotalMinor = 0,
    this.estimatedTotalCurrencyCode,
    this.errorMessage,
  });

  final DashboardOverviewStatus status;
  final List<DashboardListOverview> recentLists;
  final int activeListCount;
  final int totalItemCount;
  final int purchasedItemCount;

  /// Sum of converted active-list estimates in display currency minor units.
  final int estimatedTotalMinor;

  final String? estimatedTotalCurrencyCode;
  final String? errorMessage;

  int get remainingItemCount => totalItemCount - purchasedItemCount;

  int get progressPercent {
    if (totalItemCount == 0) return 0;
    return ((purchasedItemCount / totalItemCount) * 100).round();
  }

  DashboardOverviewState copyWith({
    DashboardOverviewStatus? status,
    List<DashboardListOverview>? recentLists,
    int? activeListCount,
    int? totalItemCount,
    int? purchasedItemCount,
    int? estimatedTotalMinor,
    String? estimatedTotalCurrencyCode,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardOverviewState(
      status: status ?? this.status,
      recentLists: recentLists ?? this.recentLists,
      activeListCount: activeListCount ?? this.activeListCount,
      totalItemCount: totalItemCount ?? this.totalItemCount,
      purchasedItemCount: purchasedItemCount ?? this.purchasedItemCount,
      estimatedTotalMinor: estimatedTotalMinor ?? this.estimatedTotalMinor,
      estimatedTotalCurrencyCode:
          estimatedTotalCurrencyCode ?? this.estimatedTotalCurrencyCode,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
