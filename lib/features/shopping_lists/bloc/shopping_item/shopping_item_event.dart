import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';


part 'shopping_item_event.freezed.dart';

@freezed
sealed class ShoppingItemEvent with _$ShoppingItemEvent {
  const factory ShoppingItemEvent.load({
    required String listId,
  }) = LoadShoppingItems;

  const factory ShoppingItemEvent.add({
    required String listId,
    required String name,
    @Default(1) double quantity,
    String? unit,
    String? category,
    @Default(0) int estimatedPriceMinor,
  }) = AddShoppingItemEvent;

  const factory ShoppingItemEvent.update({
    required ShoppingItem item,
  }) = UpdateShoppingItemEvent;

  const factory ShoppingItemEvent.delete({
    required String itemId,
  }) = DeleteShoppingItemEvent;

  const factory ShoppingItemEvent.togglePurchased({
    required String itemId,
    required bool isPurchased,
  }) = ToggleShoppingItemEvent;

  const factory ShoppingItemEvent.refreshTotals({
    required String listId,
  }) = RefreshShoppingTotalsEvent;
}