import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import '../../domain/entities/shopping_list.dart';
import '../../../../core/database/dao/shopping_list_dao.dart';
import '../models/shopping_list_model.dart';

class ShoppingListRepositoryImpl implements ShoppingListRepository {
  ShoppingListRepositoryImpl(this._dao);

  final ShoppingListDao _dao;

  @override
  Future<void> createList(ShoppingList list) async {
    final model = ShoppingListModel.fromEntity(list);
    await _dao.insert(model);
  }

  @override
  Future<ShoppingList?> getListById(String id) async {
    final model = await _dao.getById(id);
    return model?.toEntity();
  }

  @override
  Future<List<ShoppingList>> getAllLists() async {
    final models = await _dao.getAll();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ShoppingList>> getActiveLists() async {
    final models = await _dao.getActiveLists();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ShoppingList>> getCompletedLists() async {
    final models = await _dao.getCompletedLists();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ShoppingList>> searchLists(String query) async {
    final models = await _dao.search(query);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> updateList(ShoppingList list) async {
    final model = ShoppingListModel.fromEntity(list);
    final updatedRows = await _dao.update(model);

    if (updatedRows == 0) {
      throw StateError('Shopping list not found: ${list.id}');
    }
  }

  @override
  Future<void> deleteList(String id) async {
    await _dao.delete(id);
  }

  @override
  Future<int> getActiveListCount() {
    return _dao.getActiveCount();
  }
}