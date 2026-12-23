import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/create_shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/delete_shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_lists.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/search_shopping_lists.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/update_shopping_list.dart';

import 'shopping_list_event.dart';
import 'shopping_list_state.dart';

class ShoppingListBloc
    extends Bloc<ShoppingListEvent, ShoppingListState> {
  ShoppingListBloc({
    required CreateShoppingList createShoppingList,
    required GetShoppingLists getShoppingLists,
    required UpdateShoppingList updateShoppingList,
    required DeleteShoppingList deleteShoppingList,
    required SearchShoppingLists searchShoppingLists,
  })  : _createShoppingList = createShoppingList,
        _getShoppingLists = getShoppingLists,
        _updateShoppingList = updateShoppingList,
        _deleteShoppingList = deleteShoppingList,
        _searchShoppingLists = searchShoppingLists,
        super(const ShoppingListState()) {
    on<LoadAllShoppingLists>(_onLoadAll);
    on<LoadActiveShoppingLists>(_onLoadActive);
    on<LoadCompletedShoppingLists>(_onLoadCompleted);
    on<CreateShoppingListEvent>(_onCreate);
    on<UpdateShoppingListEvent>(_onUpdate);
    on<DeleteShoppingListEvent>(_onDelete);
    on<SearchShoppingListsEvent>(_onSearch);
  }

  final CreateShoppingList _createShoppingList;
  final GetShoppingLists _getShoppingLists;
  final UpdateShoppingList _updateShoppingList;
  final DeleteShoppingList _deleteShoppingList;
  final SearchShoppingLists _searchShoppingLists;

  Future<void> _onLoadAll(
    LoadAllShoppingLists event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(
      status: ShoppingListStatus.loading,
      errorMessage: null,
    ));

    try {
      final lists = await _getShoppingLists();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onLoadActive(
    LoadActiveShoppingLists event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(
      status: ShoppingListStatus.loading,
      errorMessage: null,
    ));

    try {
      final lists = await _getShoppingLists.getActive();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onLoadCompleted(
    LoadCompletedShoppingLists event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(
      status: ShoppingListStatus.loading,
      errorMessage: null,
    ));

    try {
      final lists = await _getShoppingLists.getCompleted();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onCreate(
    CreateShoppingListEvent event,
    Emitter<ShoppingListState> emit,
  ) async {
    try {
      await _createShoppingList(
        name: event.name,
        currencyCode: event.currencyCode,
      );

      final lists = await _getShoppingLists();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onUpdate(
    UpdateShoppingListEvent event,
    Emitter<ShoppingListState> emit,
  ) async {
    try {
      await _updateShoppingList(event.list);

      final lists = await _getShoppingLists();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onDelete(
    DeleteShoppingListEvent event,
    Emitter<ShoppingListState> emit,
  ) async {
    try {
      await _deleteShoppingList(event.id);

      final lists = await _getShoppingLists();

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  Future<void> _onSearch(
    SearchShoppingListsEvent event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(
      status: ShoppingListStatus.loading,
      errorMessage: null,
    ));

    try {
      final lists = await _searchShoppingLists(event.query);

      emit(state.copyWith(
        status: ShoppingListStatus.success,
        lists: lists,
        errorMessage: null,
      ));
    } catch (error) {
      _emitFailure(emit, error);
    }
  }

  void _emitFailure(
    Emitter<ShoppingListState> emit,
    Object error,
  ) {
    emit(state.copyWith(
      status: ShoppingListStatus.failure,
      errorMessage: error.toString(),
    ));
  }
}