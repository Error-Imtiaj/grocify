import '../../entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class GetShoppingItems {
  GetShoppingItems(this._repository);

  final ShoppingItemRepository _repository;

  Future<List<ShoppingItem>> call(String listId) {
    return _repository.getItemsByListId(listId);
  }

  Future<List<ShoppingItem>> getPurchased(String listId) {
    return _repository.getPurchasedItems(listId);
  }

  Future<List<ShoppingItem>> getPending(String listId) {
    return _repository.getPendingItems(listId);
  }

  Future<int> getItemCount(String listId) {
    return _repository.getItemCount(listId);
  }

  Future<int> getPurchasedCount(String listId) {
    return _repository.getPurchasedCount(listId);
  }
}