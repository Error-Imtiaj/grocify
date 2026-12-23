import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import '../../entities/shopping_list.dart';

class GetShoppingListById {
  GetShoppingListById(this._repository);

  final ShoppingListRepository _repository;

  Future<ShoppingList?> call(String id) {
    return _repository.getListById(id);
  }
}