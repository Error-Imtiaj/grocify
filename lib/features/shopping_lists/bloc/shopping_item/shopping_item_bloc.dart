import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/add_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/delete_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_items.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/toggle_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/update_shopping_item.dart';


import 'shopping_item_event.dart';
import 'shopping_item_state.dart';

class ShoppingItemBloc
    extends Bloc<ShoppingItemEvent, ShoppingItemState> {
  ShoppingItemBloc({
    required AddShoppingItem addShoppingItem,
    required GetShoppingItems getShoppingItems,
    required UpdateShoppingItem updateShoppingItem,
    required DeleteShoppingItem deleteShoppingItem,
    required ToggleShoppingItem toggleShoppingItem,
    required GetShoppingTotals getShoppingTotals,
  })  : _addShoppingItem = addShoppingItem,
        _getShoppingItems = getShoppingItems,
        _updateShoppingItem = updateShoppingItem,
        _deleteShoppingItem = deleteShoppingItem,
        _toggleShoppingItem = toggleShoppingItem,
        _getShoppingTotals = getShoppingTotals,
        super(const ShoppingItemState()) {
    on<LoadShoppingItems>(_onLoad);
    on<AddShoppingItemEvent>(_onAdd);
    on<UpdateShoppingItemEvent>(_onUpdate);
    on<DeleteShoppingItemEvent>(_onDelete);
    on<ToggleShoppingItemEvent>(_onTogglePurchased);
    on<RefreshShoppingTotalsEvent>(_onRefreshTotals);
  }

  final AddShoppingItem _addShoppingItem;
  final GetShoppingItems _getShoppingItems;
  final UpdateShoppingItem _updateShoppingItem;
  final DeleteShoppingItem _deleteShoppingItem;
  final ToggleShoppingItem _toggleShoppingItem;
  final GetShoppingTotals _getShoppingTotals;

  String? _currentListId;

  Future<void> _onLoad(
    LoadShoppingItems event,
    Emitter<ShoppingItemState> emit,
  ) async {
    _currentListId = event.listId;

    emit(state.copyWith(
      status: ShoppingItemStatus.loading,
      errorMessage: null,
    ));

    try {
      final items = await _getShoppingItems(event.listId);
      final totals = await _getShoppingTotals(event.listId);

      emit(state.copyWith(
        status: ShoppingItemStatus.success,
        items: items,
        totals: totals,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onAdd(
    AddShoppingItemEvent event,
    Emitter<ShoppingItemState> emit,
  ) async {
    try {
      await _addShoppingItem(
        listId: event.listId,
        name: event.name,
        quantity: event.quantity,
        unit: event.unit,
        category: event.category,
        estimatedPriceMinor: event.estimatedPriceMinor,
      );

      await _reload(event.listId, emit);
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onUpdate(
    UpdateShoppingItemEvent event,
    Emitter<ShoppingItemState> emit,
  ) async {
    try {
      await _updateShoppingItem(event.item);

      await _reload(event.item.listId, emit);
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onDelete(
    DeleteShoppingItemEvent event,
    Emitter<ShoppingItemState> emit,
  ) async {
    try {
      await _deleteShoppingItem(event.itemId);

      if (_currentListId != null) {
        await _reload(_currentListId!, emit);
      }
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onTogglePurchased(
    ToggleShoppingItemEvent event,
    Emitter<ShoppingItemState> emit,
  ) async {
    try {
      await _toggleShoppingItem(
        itemId: event.itemId,
        isPurchased: event.isPurchased,
      );

      if (_currentListId != null) {
        await _reload(_currentListId!, emit);
      }
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onRefreshTotals(
    RefreshShoppingTotalsEvent event,
    Emitter<ShoppingItemState> emit,
  ) async {
    try {
      final totals = await _getShoppingTotals(event.listId);

      emit(state.copyWith(
        totals: totals,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _reload(
    String listId,
    Emitter<ShoppingItemState> emit,
  ) async {
    final items = await _getShoppingItems(listId);
    final totals = await _getShoppingTotals(listId);

    emit(state.copyWith(
      status: ShoppingItemStatus.success,
      items: items,
      totals: totals,
      errorMessage: null,
    ));
  }

  void _emitFailure(
    Emitter<ShoppingItemState> emit,
    Object error,
  ) {
    emit(state.copyWith(
      status: ShoppingItemStatus.failure,
      errorMessage: error.toString(),
    ));
  }
}