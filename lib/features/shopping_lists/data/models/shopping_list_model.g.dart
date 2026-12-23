// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShoppingListModel _$ShoppingListModelFromJson(Map<String, dynamic> json) =>
    _ShoppingListModel(
      id: json['id'] as String,
      name: json['name'] as String,
      currencyCode: json['currency_code'] as String? ?? 'BDT',
      status: json['status'] as String? ?? 'active',
      createdAt: (json['created_at'] as num).toInt(),
      updatedAt: (json['updated_at'] as num).toInt(),
      completedAt: (json['completed_at'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ShoppingListModelToJson(_ShoppingListModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency_code': instance.currencyCode,
      'status': instance.status,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'completed_at': instance.completedAt,
    };
