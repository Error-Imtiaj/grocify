import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

import '../../../../core/database/dao/shopping_item_dao.dart';
import '../../domain/entities/shopping_item.dart';
import '../models/shopping_item_model.dart';

class ShoppingItemRepositoryImpl implements ShoppingItemRepository {
  ShoppingItemRepositoryImpl(this._dao);

  final ShoppingItemDao _dao;

  @override
  Future<void> addItem(ShoppingItem item) async {
    final model = ShoppingItemModel.fromEntity(item);
    await _dao.insert(model);
  }

  @override
  Future<ShoppingItem?> getItemById(String id) async {
    final model = await _dao.getById(id);
    return model?.toEntity();
  }

  @override
  Future<List<ShoppingItem>> getItemsByListId(String listId) async {
    final models = await _dao.getByListId(listId);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ShoppingItem>> getPurchasedItems(String listId) async {
    final models = await _dao.getPurchasedItems(listId);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ShoppingItem>> getPendingItems(String listId) async {
    final models = await _dao.getPendingItems(listId);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> updateItem(ShoppingItem item) async {
    final model = ShoppingItemModel.fromEntity(item);
    final updatedRows = await _dao.update(model);

    if (updatedRows == 0) {
      throw StateError('Shopping item not found: ${item.id}');
    }
  }

  @override
  Future<void> deleteItem(String id) async {
    await _dao.delete(id);
  }

  @override
  Future<void> deleteItemsByListId(String listId) async {
    await _dao.deleteByListId(listId);
  }

  @override
  Future<void> togglePurchased({
    required String itemId,
    required bool isPurchased,
  }) async {
    final updatedRows = await _dao.togglePurchased(
      itemId: itemId,
      isPurchased: isPurchased,
    );

    if (updatedRows == 0) {
      throw StateError('Shopping item not found: $itemId');
    }
  }

  @override
  Future<int> getEstimatedTotal(String listId) {
    return _dao.getEstimatedTotal(listId);
  }

  @override
  Future<int> getActualTotal(String listId) {
    return _dao.getActualTotal(listId);
  }

  @override
  Future<int> getItemCount(String listId) {
    return _dao.getItemCount(listId);
  }

  @override
  Future<int> getPurchasedCount(String listId) {
    return _dao.getPurchasedCount(listId);
  }
}