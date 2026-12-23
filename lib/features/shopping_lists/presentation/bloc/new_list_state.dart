
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:grocify/features/shopping_lists/presentation/utils/product_categories.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_units.dart';

part 'new_list_state.freezed.dart';

enum NewListSaveStatus {
  initial,
  saving,
  success,
  failure,
}

@freezed
abstract class DraftProduct with _$DraftProduct {
  const DraftProduct._();

  const factory DraftProduct({
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) = _DraftProduct;

  double get totalPrice => quantity * unitPrice;
}

@freezed
abstract class NewListState with _$NewListState {
  const NewListState._();

  const factory NewListState({
    @Default('') String listName,
    @Default([]) List<DraftProduct> products,
    @Default(ProductUnits.defaultUnit) String selectedUnit,
    @Default(ProductCategories.defaultCategory) String selectedCategory,
    @Default(NewListSaveStatus.initial) NewListSaveStatus saveStatus,
    String? errorMessage,
    String? successMessage,
  }) = _NewListState;

  double get estimatedTotal {
    return products.fold(
      0,
      (total, product) => total + product.totalPrice,
    );
  }

  int get productCount => products.length;

  bool get canSave =>
      listName.trim().isNotEmpty && products.isNotEmpty;
}
