import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';



part 'shopping_list_state.freezed.dart';

enum ShoppingListStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class ShoppingListState with _$ShoppingListState {
  const factory ShoppingListState({
    @Default(ShoppingListStatus.initial)
    ShoppingListStatus status,

    @Default([])
    List<ShoppingList> lists,

    String? errorMessage,
  }) = _ShoppingListState;
}