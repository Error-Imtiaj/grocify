import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';
import 'package:uuid/uuid.dart';

import '../../entities/shopping_list.dart';

class CreateShoppingList {
  CreateShoppingList(this._repository);

  final ShoppingListRepository _repository;
  final Uuid _uuid = const Uuid();

  Future<ShoppingList> call({
    required String name,
    required String currencyCode,
  }) async {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      throw ArgumentError('Shopping list name cannot be empty.');
    }

    final now = DateTime.now();

    final list = ShoppingList(
      id: _uuid.v4(),
      name: trimmedName,
      currencyCode: currencyCode,
      status: ShoppingListStatus.active,
      createdAt: now,
      updatedAt: now,
    );

    await _repository.createList(list);

    return list;
  }
}