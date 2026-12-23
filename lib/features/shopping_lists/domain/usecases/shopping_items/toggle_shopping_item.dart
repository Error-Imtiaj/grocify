import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class ToggleShoppingItem {
  ToggleShoppingItem(this._repository);

  final ShoppingItemRepository _repository;

  Future<void> call({
    required String itemId,
    required bool isPurchased,
  }) {
    return _repository.togglePurchased(
      itemId: itemId,
      isPurchased: isPurchased,
    );
  }
}