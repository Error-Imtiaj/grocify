import '../entities/shopping_list.dart';

abstract class ShoppingListRepository {
  Future<void> createList(ShoppingList list);

  Future<ShoppingList?> getListById(String id);

  Future<List<ShoppingList>> getAllLists();

  Future<List<ShoppingList>> getActiveLists();

  Future<List<ShoppingList>> getCompletedLists();

  Future<List<ShoppingList>> searchLists(String query);

  Future<void> updateList(ShoppingList list);

  Future<void> deleteList(String id);

  Future<int> getActiveListCount();
}