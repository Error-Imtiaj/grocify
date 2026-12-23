
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/add_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/create_shopping_list.dart';

import 'new_list_event.dart';
import 'new_list_state.dart';

class NewListBloc extends Bloc<NewListEvent, NewListState> {
  NewListBloc({
    required CreateShoppingList createShoppingList,
    required AddShoppingItem addShoppingItem,
  })  : _createShoppingList = createShoppingList,
        _addShoppingItem = addShoppingItem,
        super(const NewListState()) {
    on<AddDraftProduct>(_onAddProduct);
    on<UpdateDraftProduct>(_onUpdateProduct);
    on<DeleteDraftProduct>(_onDeleteProduct);
    on<UpdateDraftListName>(_onUpdateListName);
    on<UpdateFormUnit>(_onUpdateFormUnit);
    on<UpdateFormCategory>(_onUpdateFormCategory);
    on<SaveDraftShoppingList>(_onSaveList);
    on<ResetNewList>(_onReset);
  }

  final CreateShoppingList _createShoppingList;
  final AddShoppingItem _addShoppingItem;

  void _onAddProduct(
    AddDraftProduct event,
    Emitter<NewListState> emit,
  ) {
    final product = DraftProduct(
      name: event.name.trim(),
      quantity: event.quantity,
      unit: event.unit,
      category: event.category,
      unitPrice: event.unitPrice,
    );

    emit(
      state.copyWith(
        products: [...state.products, product],
        selectedUnit: state.selectedUnit,
        selectedCategory: state.selectedCategory,
        saveStatus: NewListSaveStatus.initial,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void _onUpdateProduct(
    UpdateDraftProduct event,
    Emitter<NewListState> emit,
  ) {
    if (event.index < 0 || event.index >= state.products.length) {
      return;
    }

    final updatedProducts = [...state.products];

    updatedProducts[event.index] = DraftProduct(
      name: event.name.trim(),
      quantity: event.quantity,
      unit: event.unit,
      category: event.category,
      unitPrice: event.unitPrice,
    );

    emit(
      state.copyWith(
        products: updatedProducts,
        saveStatus: NewListSaveStatus.initial,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void _onDeleteProduct(
    DeleteDraftProduct event,
    Emitter<NewListState> emit,
  ) {
    if (event.index < 0 || event.index >= state.products.length) {
      return;
    }

    final updatedProducts = [...state.products]
      ..removeAt(event.index);

    emit(
      state.copyWith(
        products: updatedProducts,
        saveStatus: NewListSaveStatus.initial,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void _onUpdateListName(
    UpdateDraftListName event,
    Emitter<NewListState> emit,
  ) {
    emit(
      state.copyWith(
        listName: event.name,
        saveStatus: NewListSaveStatus.initial,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void _onUpdateFormUnit(
    UpdateFormUnit event,
    Emitter<NewListState> emit,
  ) {
    emit(state.copyWith(selectedUnit: event.unit));
  }

  void _onUpdateFormCategory(
    UpdateFormCategory event,
    Emitter<NewListState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }

  Future<void> _onSaveList(
    SaveDraftShoppingList event,
    Emitter<NewListState> emit,
  ) async {
    if (state.saveStatus == NewListSaveStatus.saving) return;

    if (!state.canSave) {
      emit(
        state.copyWith(
          saveStatus: NewListSaveStatus.failure,
          errorMessage: state.listName.trim().isEmpty
              ? 'Please enter a shopping list name.'
              : 'Please add at least one product.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        saveStatus: NewListSaveStatus.saving,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final savedList = await _createShoppingList(
        name: state.listName.trim(),
        currencyCode: event.currencyCode,
      );

      final products = List<DraftProduct>.from(state.products);

      for (var index = 0; index < products.length; index++) {
        final product = products[index];

        await _addShoppingItem(
          listId: savedList.id,
          name: product.name,
          quantity: product.quantity,
          unit: product.unit,
          category: product.category,
          estimatedPriceMinor: _toMinorUnits(
            product.unitPrice,
            event.decimalDigits,
          ),
          sortOrder: index,
        );
      }

      emit(
        state.copyWith(
          listName: '',
          products: [],
          saveStatus: NewListSaveStatus.success,
          successMessage: 'Shopping list saved successfully!',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          saveStatus: NewListSaveStatus.failure,
          errorMessage: 'Could not save shopping list: $error',
        ),
      );
    }
  }

  void _onReset(
    ResetNewList event,
    Emitter<NewListState> emit,
  ) {
    emit(const NewListState());
  }

  int _toMinorUnits(double amount, int decimalDigits) {
    var factor = 1;

    for (var i = 0; i < decimalDigits; i++) {
      factor *= 10;
    }

    return (amount * factor).round();
  }
}
