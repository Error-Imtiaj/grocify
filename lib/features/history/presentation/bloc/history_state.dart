
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';

import 'history_event.dart';

enum HistoryStatus {
  initial,
  loading,
  success,
  failure,
}

class HistoryListEntry {
  const HistoryListEntry({
    required this.shoppingList,
    required this.totals,
  });

  final ShoppingList shoppingList;
  final ShoppingTotals totals;
}

class HistoryState {
  const HistoryState({
    this.status = HistoryStatus.initial,
    this.entries = const [],
    this.dateRange = HistoryDateRange.allTime,
    this.errorMessage,
  });

  final HistoryStatus status;
  final List<HistoryListEntry> entries;
  final HistoryDateRange dateRange;
  final String? errorMessage;

  List<HistoryListEntry> get filteredEntries {
    if (dateRange == HistoryDateRange.allTime) {
      return entries;
    }

    final now = DateTime.now();

    return entries.where((entry) {
      final date = entry.shoppingList.completedAt ??
          entry.shoppingList.updatedAt;

      switch (dateRange) {
        case HistoryDateRange.allTime:
          return true;

        case HistoryDateRange.last7Days:
          return !date.isBefore(
            DateTime(now.year, now.month, now.day)
                .subtract(const Duration(days: 6)),
          );

        case HistoryDateRange.last30Days:
          return !date.isBefore(
            DateTime(now.year, now.month, now.day)
                .subtract(const Duration(days: 29)),
          );

        case HistoryDateRange.thisYear:
          return date.year == now.year;
      }
    }).toList();
  }

  int get completedListCount => filteredEntries.length;

  int get totalItemCount => filteredEntries.fold(
        0,
        (total, entry) => total + entry.totals.itemCount,
      );

  int get purchasedItemCount => filteredEntries.fold(
        0,
        (total, entry) => total + entry.totals.purchasedCount,
      );

  HistoryState copyWith({
    HistoryStatus? status,
    List<HistoryListEntry>? entries,
    HistoryDateRange? dateRange,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HistoryState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
      dateRange: dateRange ?? this.dateRange,
      errorMessage: clearError
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
