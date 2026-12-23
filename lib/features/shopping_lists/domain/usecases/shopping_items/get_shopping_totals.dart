import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';

class ShoppingTotals {
  final int estimatedTotalMinor;
  final int actualTotalMinor;
  final int itemCount;
  final int purchasedCount;

  const ShoppingTotals({
    required this.estimatedTotalMinor,
    required this.actualTotalMinor,
    required this.itemCount,
    required this.purchasedCount,
  });

  int get pendingCount => itemCount - purchasedCount;
}

class GetShoppingTotals {
  GetShoppingTotals(this._repository);

  final ShoppingItemRepository _repository;

  Future<ShoppingTotals> call(String listId) async {
    final results = await Future.wait([
      _repository.getEstimatedTotal(listId),
      _repository.getActualTotal(listId),
      _repository.getItemCount(listId),
      _repository.getPurchasedCount(listId),
    ]);

    return ShoppingTotals(
      estimatedTotalMinor: results[0],
      actualTotalMinor: results[1],
      itemCount: results[2],
      purchasedCount: results[3],
    );
  }
}