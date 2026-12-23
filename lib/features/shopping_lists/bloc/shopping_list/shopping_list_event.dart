import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';



part 'shopping_list_event.freezed.dart';

@freezed
sealed class ShoppingListEvent with _$ShoppingListEvent {
  const factory ShoppingListEvent.loadAll() = LoadAllShoppingLists;

  const factory ShoppingListEvent.loadActive() = LoadActiveShoppingLists;

  const factory ShoppingListEvent.loadCompleted() =
      LoadCompletedShoppingLists;

  const factory ShoppingListEvent.create({
    required String name,
    required String currencyCode,
  }) = CreateShoppingListEvent;

  const factory ShoppingListEvent.update({
    required ShoppingList list,
  }) = UpdateShoppingListEvent;

  const factory ShoppingListEvent.delete({
    required String id,
  }) = DeleteShoppingListEvent;

  const factory ShoppingListEvent.search({
    required String query,
  }) = SearchShoppingListsEvent;
}