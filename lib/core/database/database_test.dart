
// import 'app_database.dart';
// import 'dao/shopping_list_dao.dart';
// import 'dao/shopping_item_dao.dart';

// Future<void> runDatabaseDebugTest() async {
//   final database = AppDatabase();

//   final listDao = ShoppingListDao(database);
//   final itemDao = ShoppingItemDao(database);

//   try {
//     print('TEST 1: Creating shopping list');

//     final listId = await listDao.createList('Weekly Grocery');

//     print('Created list: $listId');

//     print('TEST 2: Adding products');

//     final riceId = await itemDao.addItem(
//       listId: listId,
//       name: 'Rice',
//       category: 'pantry',
//       quantity: 5,
//       unit: 'kg',
//       estimatedPrice: 7000,
//     );

//     final milkId = await itemDao.addItem(
//       listId: listId,
//       name: 'Milk',
//       category: 'dairy',
//       quantity: 2,
//       unit: 'litre',
//       estimatedPrice: 9000,
//     );

//     print('Products added: $riceId, $milkId');

//     print('TEST 3: Checking estimated total');

//     final total = await itemDao.getEstimatedTotal(listId);

//     assert(total == 53000);

//     print('Estimated total: $total poisha');

//     print('TEST 4: Marking products as purchased');

//     await itemDao.togglePurchased(
//       itemId: riceId,
//       isPurchased: true,
//     );

//     await itemDao.togglePurchased(
//       itemId: milkId,
//       isPurchased: true,
//     );

//     final completedList = await listDao.getListById(listId);

//     assert(completedList?[ 'is_completed'] == 1);

//     print('List completed successfully');

//     print('TEST 5: Unmarking product');

//     await itemDao.togglePurchased(
//       itemId: milkId,
//       isPurchased: false,
//     );

//     final activeList = await listDao.getListById(listId);

//     assert(activeList?['is_completed'] == 0);

//     print('List reopened successfully');

//     print('TEST 6: Deleting list');

//     await listDao.deleteList(listId);

//     final deletedList = await listDao.getListById(listId);

//     assert(deletedList == null);

//     final deletedItems = await itemDao.getItemsByListId(listId);

//     assert(deletedItems.isEmpty);

//     print('Cascade deletion successful');

//     print('ALL DATABASE TESTS PASSED!');
//   } finally {
//     await database.close();
//   }
// }
