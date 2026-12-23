import '../../entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class UpdateShoppingItem {
  UpdateShoppingItem(this._repository);

  final ShoppingItemRepository _repository;

  Future<void> call(ShoppingItem item) {
    if (item.name.trim().isEmpty) {
      throw ArgumentError('Item name cannot be empty.');
    }

    if (item.quantity <= 0) {
      throw ArgumentError('Quantity must be greater than zero.');
    }

    if (item.estimatedPriceMinor < 0 ||
        (item.actualPriceMinor != null &&
            item.actualPriceMinor! < 0)) {
      throw ArgumentError('Price cannot be negative.');
    }

    return _repository.updateItem(
      item.copyWith(
        name: item.name.trim(),
        updatedAt: DateTime.now(),
      ),
    );
  }
}