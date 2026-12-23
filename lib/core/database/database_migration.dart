import 'package:grocify/core/constants/database_constants.dart';
import 'package:sqflite/sqflite.dart';


class DatabaseMigrations {
  DatabaseMigrations._();

  static Future<void> createV1(Database db) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConstants.shoppingListsTable} (
        ${DatabaseConstants.listId} TEXT PRIMARY KEY,
        ${DatabaseConstants.listName} TEXT NOT NULL,
        ${DatabaseConstants.listCurrencyCode} TEXT NOT NULL DEFAULT 'BDT',
        ${DatabaseConstants.listStatus} TEXT NOT NULL DEFAULT 'active'
          CHECK (
            ${DatabaseConstants.listStatus} IN ('active', 'completed')
          ),
        ${DatabaseConstants.listCreatedAt} INTEGER NOT NULL,
        ${DatabaseConstants.listUpdatedAt} INTEGER NOT NULL,
        ${DatabaseConstants.listCompletedAt} INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE ${DatabaseConstants.shoppingItemsTable} (
        ${DatabaseConstants.itemId} TEXT PRIMARY KEY,
        ${DatabaseConstants.itemListId} TEXT NOT NULL,
        ${DatabaseConstants.itemName} TEXT NOT NULL,
        ${DatabaseConstants.itemQuantity} REAL NOT NULL DEFAULT 1,
        ${DatabaseConstants.itemUnit} TEXT,
        ${DatabaseConstants.itemCategory} TEXT,
        ${DatabaseConstants.itemEstimatedPrice} INTEGER NOT NULL DEFAULT 0,
        ${DatabaseConstants.itemActualPrice} INTEGER,
        ${DatabaseConstants.itemIsPurchased} INTEGER NOT NULL DEFAULT 0
          CHECK (${DatabaseConstants.itemIsPurchased} IN (0, 1)),
        ${DatabaseConstants.itemSortOrder} INTEGER NOT NULL DEFAULT 0,
        ${DatabaseConstants.itemCreatedAt} INTEGER NOT NULL,
        ${DatabaseConstants.itemUpdatedAt} INTEGER NOT NULL,

        FOREIGN KEY (${DatabaseConstants.itemListId})
          REFERENCES ${DatabaseConstants.shoppingListsTable}
          (${DatabaseConstants.listId})
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_shopping_items_list_id
      ON ${DatabaseConstants.shoppingItemsTable}
      (${DatabaseConstants.itemListId})
    ''');

    await db.execute('''
      CREATE INDEX idx_shopping_lists_status
      ON ${DatabaseConstants.shoppingListsTable}
      (${DatabaseConstants.listStatus})
    ''');

    await db.execute('''
      CREATE INDEX idx_shopping_items_purchased
      ON ${DatabaseConstants.shoppingItemsTable}
      (${DatabaseConstants.itemListId},
       ${DatabaseConstants.itemIsPurchased})
    ''');
  }
}