import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class DeleteShoppingItem {
  DeleteShoppingItem(this._repository);

  final ShoppingItemRepository _repository;

  Future<void> call(String id) {
    if (id.trim().isEmpty) {
      throw ArgumentError('Item ID cannot be empty.');
    }

    return _repository.deleteItem(id);
  }
}