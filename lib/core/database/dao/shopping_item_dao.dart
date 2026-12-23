import 'package:grocify/core/constants/database_constants.dart';
import 'package:sqflite/sqflite.dart';

import '../../../features/shopping_lists/data/models/shopping_item_model.dart';
import '../app_database.dart';

class ShoppingItemDao {
  ShoppingItemDao(this._appDatabase);

  final AppDatabase _appDatabase;

  Future<Database> get _db => _appDatabase.database;

  /// Insert a new shopping item.
  Future<void> insert(ShoppingItemModel item) async {
    final db = await _db;

    await db.transaction((txn) async {
      await txn.insert(
        DatabaseConstants.shoppingItemsTable,
        item.toDatabase(),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );

      await _syncListCompletion(txn, item.listId);
    });
  }

  /// Retrieve one item by ID.
  Future<ShoppingItemModel?> getById(String id) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingItemsTable,
      where: '${DatabaseConstants.itemId} = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return ShoppingItemModel.fromDatabase(result.first);
  }

  /// Retrieve all items belonging to a shopping list.
  Future<List<ShoppingItemModel>> getByListId(String listId) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingItemsTable,
      where: '${DatabaseConstants.itemListId} = ?',
      whereArgs: [listId],
      orderBy: '''
        ${DatabaseConstants.itemSortOrder} ASC,
        ${DatabaseConstants.itemCreatedAt} ASC
      ''',
    );

    return result.map(ShoppingItemModel.fromDatabase).toList();
  }

  /// Retrieve purchased items.
  Future<List<ShoppingItemModel>> getPurchasedItems(
    String listId,
  ) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingItemsTable,
      where: '''
        ${DatabaseConstants.itemListId} = ?
        AND ${DatabaseConstants.itemIsPurchased} = ?
      ''',
      whereArgs: [listId, 1],
      orderBy: '${DatabaseConstants.itemSortOrder} ASC',
    );

    return result.map(ShoppingItemModel.fromDatabase).toList();
  }

  /// Retrieve unpurchased items.
  Future<List<ShoppingItemModel>> getPendingItems(
    String listId,
  ) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingItemsTable,
      where: '''
        ${DatabaseConstants.itemListId} = ?
        AND ${DatabaseConstants.itemIsPurchased} = ?
      ''',
      whereArgs: [listId, 0],
      orderBy: '${DatabaseConstants.itemSortOrder} ASC',
    );

    return result.map(ShoppingItemModel.fromDatabase).toList();
  }

  /// Update an existing item.
  Future<int> update(ShoppingItemModel item) async {
    final db = await _db;

    return db.transaction((txn) async {
      final result = await txn.update(
        DatabaseConstants.shoppingItemsTable,
        item.toDatabase(),
        where: '${DatabaseConstants.itemId} = ?',
        whereArgs: [item.id],
        conflictAlgorithm: ConflictAlgorithm.abort,
      );

      if (result > 0) {
        await _syncListCompletion(txn, item.listId);
      }

      return result;
    });
  }

  /// Delete an item.
  Future<int> delete(String id) async {
    final db = await _db;

    return db.transaction((txn) async {
      final existing = await txn.query(
        DatabaseConstants.shoppingItemsTable,
        columns: [DatabaseConstants.itemListId],
        where: '${DatabaseConstants.itemId} = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (existing.isEmpty) return 0;

      final listId =
          existing.first[DatabaseConstants.itemListId] as String;

      final result = await txn.delete(
        DatabaseConstants.shoppingItemsTable,
        where: '${DatabaseConstants.itemId} = ?',
        whereArgs: [id],
      );

      await _syncListCompletion(txn, listId);

      return result;
    });
  }

  /// Delete every item in a shopping list.
  Future<int> deleteByListId(String listId) async {
    final db = await _db;

    return db.transaction((txn) async {
      final result = await txn.delete(
        DatabaseConstants.shoppingItemsTable,
        where: '${DatabaseConstants.itemListId} = ?',
        whereArgs: [listId],
      );

      await _syncListCompletion(txn, listId);

      return result;
    });
  }

  /// Mark an item as purchased or unpurchased.
  Future<int> togglePurchased({
    required String itemId,
    required bool isPurchased,
  }) async {
    final db = await _db;

    return db.transaction((txn) async {
      final existing = await txn.query(
        DatabaseConstants.shoppingItemsTable,
        columns: [DatabaseConstants.itemListId],
        where: '${DatabaseConstants.itemId} = ?',
        whereArgs: [itemId],
        limit: 1,
      );

      if (existing.isEmpty) return 0;

      final listId =
          existing.first[DatabaseConstants.itemListId] as String;

      final result = await txn.update(
        DatabaseConstants.shoppingItemsTable,
        {
          DatabaseConstants.itemIsPurchased: isPurchased ? 1 : 0,
          DatabaseConstants.itemUpdatedAt:
              DateTime.now().millisecondsSinceEpoch,
        },
        where: '${DatabaseConstants.itemId} = ?',
        whereArgs: [itemId],
      );

      await _syncListCompletion(txn, listId);

      return result;
    });
  }

  /// Calculate the estimated total of all items.
  ///
  /// Quantity is multiplied by the unit price.
  Future<int> getEstimatedTotal(String listId) async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COALESCE(
        SUM(${DatabaseConstants.itemEstimatedPrice} *
            ${DatabaseConstants.itemQuantity}),
        0
      ) AS total
      FROM ${DatabaseConstants.shoppingItemsTable}
      WHERE ${DatabaseConstants.itemListId} = ?
      ''',
      [listId],
    );

    final value = result.first['total'] as num?;

    return (value ?? 0).round();
  }

  /// Calculate the actual total for purchased items.
  ///
  /// Items without an actual price are excluded.
  Future<int> getActualTotal(String listId) async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COALESCE(
        SUM(${DatabaseConstants.itemActualPrice} *
            ${DatabaseConstants.itemQuantity}),
        0
      ) AS total
      FROM ${DatabaseConstants.shoppingItemsTable}
      WHERE ${DatabaseConstants.itemListId} = ?
        AND ${DatabaseConstants.itemIsPurchased} = 1
        AND ${DatabaseConstants.itemActualPrice} IS NOT NULL
      ''',
      [listId],
    );

    final value = result.first['total'] as num?;

    return (value ?? 0).round();
  }

  /// Count all items in a list.
  Future<int> getItemCount(String listId) async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) AS total
      FROM ${DatabaseConstants.shoppingItemsTable}
      WHERE ${DatabaseConstants.itemListId} = ?
      ''',
      [listId],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Count purchased items in a list.
  Future<int> getPurchasedCount(String listId) async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) AS total
      FROM ${DatabaseConstants.shoppingItemsTable}
      WHERE ${DatabaseConstants.itemListId} = ?
        AND ${DatabaseConstants.itemIsPurchased} = 1
      ''',
      [listId],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Synchronize the parent shopping list status.
  ///
  /// A list is completed only when it has at least one item
  /// and every item is purchased.
  ///
  /// Completion time is preserved while the list remains completed.
  Future<void> _syncListCompletion(
    Transaction txn,
    String listId,
  ) async {
    final result = await txn.rawQuery(
      '''
      SELECT
        COUNT(*) AS total,
        SUM(
          CASE
            WHEN ${DatabaseConstants.itemIsPurchased} = 1 THEN 1
            ELSE 0
          END
        ) AS purchased
      FROM ${DatabaseConstants.shoppingItemsTable}
      WHERE ${DatabaseConstants.itemListId} = ?
      ''',
      [listId],
    );

    final total = (result.first['total'] as num?)?.toInt() ?? 0;
    final purchased =
        (result.first['purchased'] as num?)?.toInt() ?? 0;

    final shouldBeCompleted = total > 0 && total == purchased;

    final listResult = await txn.query(
      DatabaseConstants.shoppingListsTable,
      columns: [
        DatabaseConstants.listStatus,
        DatabaseConstants.listCompletedAt,
      ],
      where: '${DatabaseConstants.listId} = ?',
      whereArgs: [listId],
      limit: 1,
    );

    if (listResult.isEmpty) return;

    final currentStatus =
        listResult.first[DatabaseConstants.listStatus] as String;

    final currentCompletedAt =
        listResult.first[DatabaseConstants.listCompletedAt] as int?;

    final now = DateTime.now().millisecondsSinceEpoch;

    if (shouldBeCompleted) {
      await txn.update(
        DatabaseConstants.shoppingListsTable,
        {
          DatabaseConstants.listStatus:
              DatabaseConstants.statusCompleted,
          DatabaseConstants.listCompletedAt:
              currentStatus == DatabaseConstants.statusCompleted
                  ? currentCompletedAt ?? now
                  : now,
          DatabaseConstants.listUpdatedAt: now,
        },
        where: '${DatabaseConstants.listId} = ?',
        whereArgs: [listId],
      );
    } else {
      await txn.update(
        DatabaseConstants.shoppingListsTable,
        {
          DatabaseConstants.listStatus:
              DatabaseConstants.statusActive,
          DatabaseConstants.listCompletedAt: null,
          DatabaseConstants.listUpdatedAt: now,
        },
        where: '${DatabaseConstants.listId} = ?',
        whereArgs: [listId],
      );
    }
  }
}