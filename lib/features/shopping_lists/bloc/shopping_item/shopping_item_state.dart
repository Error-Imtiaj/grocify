import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';



part 'shopping_item_state.freezed.dart';

enum ShoppingItemStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class ShoppingItemState with _$ShoppingItemState {
  const factory ShoppingItemState({
    @Default(ShoppingItemStatus.initial)
    ShoppingItemStatus status,

    @Default([])
    List<ShoppingItem> items,

    ShoppingTotals? totals,

    String? errorMessage,
  }) = _ShoppingItemState;
}