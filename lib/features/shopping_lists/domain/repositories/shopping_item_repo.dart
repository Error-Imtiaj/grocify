import '../entities/shopping_item.dart';

abstract class ShoppingItemRepository {
  Future<void> addItem(ShoppingItem item);

  Future<ShoppingItem?> getItemById(String id);

  Future<List<ShoppingItem>> getItemsByListId(String listId);

  Future<List<ShoppingItem>> getPurchasedItems(String listId);

  Future<List<ShoppingItem>> getPendingItems(String listId);

  Future<void> updateItem(ShoppingItem item);

  Future<void> deleteItem(String id);

  Future<void> deleteItemsByListId(String listId);

  Future<void> togglePurchased({
    required String itemId,
    required bool isPurchased,
  });

  Future<int> getEstimatedTotal(String listId);

  Future<int> getActualTotal(String listId);

  Future<int> getItemCount(String listId);

  Future<int> getPurchasedCount(String listId);
}