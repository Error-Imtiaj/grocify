
import 'package:uuid/uuid.dart';
import '../../entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class AddShoppingItem {
  AddShoppingItem(this._repository);

  final ShoppingItemRepository _repository;
  final Uuid _uuid = const Uuid();

  Future<ShoppingItem> call({
    required String listId,
    required String name,
    double quantity = 1,
    String? unit,
    String? category,
    int estimatedPriceMinor = 0,
    int? sortOrder,
  }) async {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      throw ArgumentError('Item name cannot be empty.');
    }

    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than zero.');
    }

    if (estimatedPriceMinor < 0) {
      throw ArgumentError('Price cannot be negative.');
    }

    final now = DateTime.now();

    final item = ShoppingItem(
      id: _uuid.v4(),
      listId: listId,
      name: trimmedName,
      quantity: quantity,
      unit: unit,
      category: category,
      estimatedPriceMinor: estimatedPriceMinor,
      sortOrder: sortOrder ?? 0,
      createdAt: now,
      updatedAt: now,
    );

    await _repository.addItem(item);

    return item;
  }
}