
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_lists.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';

import 'history_event.dart';
import 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc({
    required GetShoppingLists getShoppingLists,
    required GetShoppingTotals getShoppingTotals,
  })  : _getShoppingLists = getShoppingLists,
        _getShoppingTotals = getShoppingTotals,
        super(const HistoryState()) {
    on<LoadHistory>(_onLoadHistory);
    on<ChangeHistoryDateRange>(_onChangeDateRange);
  }

  final GetShoppingLists _getShoppingLists;
  final GetShoppingTotals _getShoppingTotals;

  Future<void> _onLoadHistory(
    LoadHistory event,
    Emitter<HistoryState> emit,
  ) async {
    emit(state.copyWith(
      status: HistoryStatus.loading,
      clearError: true,
    ));

    try {
      final lists = await _getShoppingLists.getCompleted();

      final sortedLists = [...lists]
        ..sort((a, b) {
          final aDate = a.completedAt ?? a.updatedAt;
          final bDate = b.completedAt ?? b.updatedAt;
          return bDate.compareTo(aDate);
        });

      final entries = await Future.wait(
        sortedLists.map((list) async {
          final totals = await _getShoppingTotals(list.id);

          return HistoryListEntry(
            shoppingList: list,
            totals: totals,
          );
        }),
      );

      emit(state.copyWith(
        status: HistoryStatus.success,
        entries: entries,
      ));
    } catch (error) {
      emit(state.copyWith(
        status: HistoryStatus.failure,
        errorMessage: error.toString(),
      ));
    }
  }

  void _onChangeDateRange(
    ChangeHistoryDateRange event,
    Emitter<HistoryState> emit,
  ) {
    emit(state.copyWith(dateRange: event.range));
  }
}
