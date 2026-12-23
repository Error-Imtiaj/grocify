class DatabaseConstants {
  DatabaseConstants._();

  static const String databaseName = 'grocify.db';

  // Increment this whenever the database schema changes.
  static const int databaseVersion = 1;

  // Table names
  static const String shoppingListsTable = 'shopping_lists';
  static const String shoppingItemsTable = 'shopping_items';

  // Shopping list columns
  static const String listId = 'id';
  static const String listName = 'name';
  static const String listCurrencyCode = 'currency_code';
  static const String listStatus = 'status';
  static const String listCreatedAt = 'created_at';
  static const String listUpdatedAt = 'updated_at';
  static const String listCompletedAt = 'completed_at';

  // Shopping item columns
  static const String itemId = 'id';
  static const String itemListId = 'list_id';
  static const String itemName = 'name';
  static const String itemQuantity = 'quantity';
  static const String itemUnit = 'unit';
  static const String itemCategory = 'category';
  static const String itemEstimatedPrice = 'estimated_price_minor';
  static const String itemActualPrice = 'actual_price_minor';
  static const String itemIsPurchased = 'is_purchased';
  static const String itemSortOrder = 'sort_order';
  static const String itemCreatedAt = 'created_at';
  static const String itemUpdatedAt = 'updated_at';

  // List statuses
  static const String statusActive = 'active';
  static const String statusCompleted = 'completed';

  // Default currency for new installations.
  static const String defaultCurrencyCode = 'BDT';
}