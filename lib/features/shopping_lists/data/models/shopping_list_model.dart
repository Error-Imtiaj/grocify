import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/shopping_list.dart';

part 'shopping_list_model.freezed.dart';
part 'shopping_list_model.g.dart';

@freezed
abstract class ShoppingListModel with _$ShoppingListModel {
  const ShoppingListModel._();

  const factory ShoppingListModel({
    required String id,
    required String name,

    @Default('BDT')
    @JsonKey(name: 'currency_code')
    String currencyCode,

    @Default('active')
    String status,

    @JsonKey(name: 'created_at')
    required int createdAt,

    @JsonKey(name: 'updated_at')
    required int updatedAt,

    @JsonKey(name: 'completed_at')
    int? completedAt,
  }) = _ShoppingListModel;

  factory ShoppingListModel.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListModelFromJson(json);

  factory ShoppingListModel.fromEntity(ShoppingList entity) {
    return ShoppingListModel(
      id: entity.id,
      name: entity.name,
      currencyCode: entity.currencyCode,
      status: entity.status.name,
      createdAt: entity.createdAt.millisecondsSinceEpoch,
      updatedAt: entity.updatedAt.millisecondsSinceEpoch,
      completedAt: entity.completedAt?.millisecondsSinceEpoch,
    );
  }

  ShoppingList toEntity() {
    return ShoppingList(
      id: id,
      name: name,
      currencyCode: currencyCode,
      status: status == 'completed'
          ? ShoppingListStatus.completed
          : ShoppingListStatus.active,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
      completedAt: completedAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(completedAt!),
    );
  }

  Map<String, Object?> toDatabase() => toJson();
}