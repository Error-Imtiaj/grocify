import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/shopping_item.dart';

part 'shopping_item_model.freezed.dart';
part 'shopping_item_model.g.dart';

@freezed
abstract class ShoppingItemModel with _$ShoppingItemModel {
  const ShoppingItemModel._();

  const factory ShoppingItemModel({
    required String id,

    @JsonKey(name: 'list_id') required String listId,

    required String name,

    @Default(1.0) double quantity,

    String? unit,
    String? category,

    @Default(0) @JsonKey(name: 'estimated_price_minor') int estimatedPriceMinor,

    @JsonKey(name: 'actual_price_minor') int? actualPriceMinor,

    @Default(false) @JsonKey(name: 'is_purchased') bool isPurchased,

    @Default(0) @JsonKey(name: 'sort_order') int sortOrder,

    @JsonKey(name: 'created_at') required int createdAt,

    @JsonKey(name: 'updated_at') required int updatedAt,
  }) = _ShoppingItemModel;

  factory ShoppingItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemModelFromJson(json);

  factory ShoppingItemModel.fromEntity(ShoppingItem entity) {
    return ShoppingItemModel(
      id: entity.id,
      listId: entity.listId,
      name: entity.name,
      quantity: entity.quantity,
      unit: entity.unit,
      category: entity.category,
      estimatedPriceMinor: entity.estimatedPriceMinor,
      actualPriceMinor: entity.actualPriceMinor,
      isPurchased: entity.isPurchased,
      sortOrder: entity.sortOrder,
      createdAt: entity.createdAt.millisecondsSinceEpoch,
      updatedAt: entity.updatedAt.millisecondsSinceEpoch,
    );
  }

  ShoppingItem toEntity() {
    return ShoppingItem(
      id: id,
      listId: listId,
      name: name,
      quantity: quantity,
      unit: unit,
      category: category,
      estimatedPriceMinor: estimatedPriceMinor,
      actualPriceMinor: actualPriceMinor,
      isPurchased: isPurchased,
      sortOrder: sortOrder,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
    );
  }

  factory ShoppingItemModel.fromDatabase(Map<String, Object?> map) {
    return ShoppingItemModel(
      id: map['id'] as String,
      listId: map['list_id'] as String,
      name: map['name'] as String,
      quantity: (map['quantity'] as num).toDouble(),
      unit: map['unit'] as String?,
      category: map['category'] as String?,
      estimatedPriceMinor: (map['estimated_price_minor'] as num).toInt(),
      actualPriceMinor: (map['actual_price_minor'] as num?)?.toInt(),
      isPurchased: (map['is_purchased'] as num).toInt() == 1,
      sortOrder: (map['sort_order'] as num).toInt(),
      createdAt: (map['created_at'] as num).toInt(),
      updatedAt: (map['updated_at'] as num).toInt(),
    );
  }

  Map<String, Object?> toDatabase() {
    return {
      'id': id,
      'list_id': listId,
      'name': name,
      'quantity': quantity,
      'unit': unit,
      'category': category,
      'estimated_price_minor': estimatedPriceMinor,
      'actual_price_minor': actualPriceMinor,
      'is_purchased': isPurchased ? 1 : 0,
      'sort_order': sortOrder,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
