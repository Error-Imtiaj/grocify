import 'package:grocify/core/constants/database_constants.dart';
import 'package:sqflite/sqflite.dart';

import '../../../features/shopping_lists/data/models/shopping_list_model.dart';
import '../app_database.dart';

class ShoppingListDao {
  ShoppingListDao(this._appDatabase);

  final AppDatabase _appDatabase;

  Future<Database> get _db => _appDatabase.database;

  /// Create a new shopping list.
  Future<void> insert(ShoppingListModel list) async {
    final db = await _db;

    await db.insert(
      DatabaseConstants.shoppingListsTable,
      list.toDatabase(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  /// Retrieve one shopping list by ID.
  Future<ShoppingListModel?> getById(String id) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      where: '${DatabaseConstants.listId} = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return ShoppingListModel.fromJson(result.first);
  }

  /// Retrieve all shopping lists.
  Future<List<ShoppingListModel>> getAll() async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      orderBy: '${DatabaseConstants.listUpdatedAt} DESC',
    );

    return result.map(ShoppingListModel.fromJson).toList();
  }

  /// Retrieve active shopping lists.
  Future<List<ShoppingListModel>> getActiveLists() async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      where: '${DatabaseConstants.listStatus} = ?',
      whereArgs: [DatabaseConstants.statusActive],
      orderBy: '${DatabaseConstants.listUpdatedAt} DESC',
    );

    return result.map(ShoppingListModel.fromJson).toList();
  }

  /// Retrieve completed shopping lists.
  Future<List<ShoppingListModel>> getCompletedLists() async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      where: '${DatabaseConstants.listStatus} = ?',
      whereArgs: [DatabaseConstants.statusCompleted],
      orderBy: '${DatabaseConstants.listCompletedAt} DESC',
    );

    return result.map(ShoppingListModel.fromJson).toList();
  }

  /// Update an existing shopping list.
  Future<int> update(ShoppingListModel list) async {
    final db = await _db;

    return db.update(
      DatabaseConstants.shoppingListsTable,
      list.toDatabase(),
      where: '${DatabaseConstants.listId} = ?',
      whereArgs: [list.id],
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  /// Delete a list.
  ///
  /// Its items are deleted automatically through ON DELETE CASCADE.
  Future<int> delete(String id) async {
    final db = await _db;

    return db.delete(
      DatabaseConstants.shoppingListsTable,
      where: '${DatabaseConstants.listId} = ?',
      whereArgs: [id],
    );
  }

  /// Search lists by name.
  Future<List<ShoppingListModel>> search(String query) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      where: '${DatabaseConstants.listName} LIKE ?',
      whereArgs: ['%$query%'],
      orderBy: '${DatabaseConstants.listUpdatedAt} DESC',
    );

    return result.map(ShoppingListModel.fromJson).toList();
  }

  /// Get the number of active shopping lists.
  Future<int> getActiveCount() async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) AS total
      FROM ${DatabaseConstants.shoppingListsTable}
      WHERE ${DatabaseConstants.listStatus} = ?
      ''',
      [DatabaseConstants.statusActive],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Check whether a list exists.
  Future<bool> exists(String id) async {
    final db = await _db;

    final result = await db.query(
      DatabaseConstants.shoppingListsTable,
      columns: [DatabaseConstants.listId],
      where: '${DatabaseConstants.listId} = ?',
      whereArgs: [id],
      limit: 1,
    );

    return result.isNotEmpty;
  }
}