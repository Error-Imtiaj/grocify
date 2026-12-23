import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_list.freezed.dart';

enum ShoppingListStatus {
  active,
  completed,
}

@freezed
abstract class ShoppingList with _$ShoppingList {
  const factory ShoppingList({
    required String id,
    required String name,

    /// Original currency of this shopping list.
    /// Changing the app's display currency must not change this value.
    @Default('BDT') String currencyCode,

    @Default(ShoppingListStatus.active)
    ShoppingListStatus status,

    required DateTime createdAt,
    required DateTime updatedAt,

    DateTime? completedAt,
  }) = _ShoppingList;
}