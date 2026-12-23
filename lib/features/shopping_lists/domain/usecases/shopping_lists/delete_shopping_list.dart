import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';


class DeleteShoppingList {
  DeleteShoppingList(this._repository);

  final ShoppingListRepository _repository;

  Future<void> call(String id) {
    if (id.trim().isEmpty) {
      throw ArgumentError('Shopping list ID cannot be empty.');
    }

    return _repository.deleteList(id);
  }
}