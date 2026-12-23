import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import '../../entities/shopping_list.dart';

class UpdateShoppingList {
  UpdateShoppingList(this._repository);

  final ShoppingListRepository _repository;

  Future<void> call(ShoppingList list) {
    if (list.name.trim().isEmpty) {
      throw ArgumentError('Shopping list name cannot be empty.');
    }

    return _repository.updateList(
      list.copyWith(
        name: list.name.trim(),
        updatedAt: DateTime.now(),
      ),
    );
  }
}