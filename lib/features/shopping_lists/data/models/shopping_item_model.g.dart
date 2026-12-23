// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShoppingItemModel _$ShoppingItemModelFromJson(Map<String, dynamic> json) =>
    _ShoppingItemModel(
      id: json['id'] as String,
      listId: json['list_id'] as String,
      name: json['name'] as String,
      quantity: (json['quantity'] as num?)?.toDouble() ?? 1.0,
      unit: json['unit'] as String?,
      category: json['category'] as String?,
      estimatedPriceMinor:
          (json['estimated_price_minor'] as num?)?.toInt() ?? 0,
      actualPriceMinor: (json['actual_price_minor'] as num?)?.toInt(),
      isPurchased: json['is_purchased'] as bool? ?? false,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      createdAt: (json['created_at'] as num).toInt(),
      updatedAt: (json['updated_at'] as num).toInt(),
    );

Map<String, dynamic> _$ShoppingItemModelToJson(_ShoppingItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'list_id': instance.listId,
      'name': instance.name,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'category': instance.category,
      'estimated_price_minor': instance.estimatedPriceMinor,
      'actual_price_minor': instance.actualPriceMinor,
      'is_purchased': instance.isPurchased,
      'sort_order': instance.sortOrder,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
