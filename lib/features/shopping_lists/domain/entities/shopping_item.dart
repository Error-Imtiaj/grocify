import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_item.freezed.dart';

@freezed
abstract class ShoppingItem with _$ShoppingItem {
  const factory ShoppingItem({
    required String id,
    required String listId,
    required String name,

    @Default(1.0) double quantity,

    String? unit,
    String? category,

    /// Prices are stored in the minor unit of the parent list currency.
    /// Example: BDT 100.50 is stored as 10050.
    @Default(0) int estimatedPriceMinor,

    int? actualPriceMinor,

    @Default(false) bool isPurchased,

    @Default(0) int sortOrder,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ShoppingItem;
}