import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import '../../entities/shopping_list.dart';

class GetShoppingLists {
  GetShoppingLists(this._repository);

  final ShoppingListRepository _repository;

  Future<List<ShoppingList>> call() {
    return _repository.getAllLists();
  }

  Future<List<ShoppingList>> getActive() {
    return _repository.getActiveLists();
  }

  Future<List<ShoppingList>> getCompleted() {
    return _repository.getCompletedLists();
  }

  Future<int> getActiveCount() {
    return _repository.getActiveListCount();
  }
}