import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import '../../entities/shopping_list.dart';

class SearchShoppingLists {
  SearchShoppingLists(this._repository);

  final ShoppingListRepository _repository;

  Future<List<ShoppingList>> call(String query) {
    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      return _repository.getAllLists();
    }

    return _repository.searchLists(trimmedQuery);
  }
}