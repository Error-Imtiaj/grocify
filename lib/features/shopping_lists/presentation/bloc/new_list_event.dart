
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_list_event.freezed.dart';

@freezed
sealed class NewListEvent with _$NewListEvent {
  const factory NewListEvent.addProduct({
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) = AddDraftProduct;

  const factory NewListEvent.updateProduct({
    required int index,
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) = UpdateDraftProduct;

  const factory NewListEvent.deleteProduct({
    required int index,
  }) = DeleteDraftProduct;

  const factory NewListEvent.updateListName({
    required String name,
  }) = UpdateDraftListName;

  const factory NewListEvent.updateFormUnit({
    required String unit,
  }) = UpdateFormUnit;

  const factory NewListEvent.updateFormCategory({
    required String category,
  }) = UpdateFormCategory;

  const factory NewListEvent.saveList({
    required String currencyCode,
    required int decimalDigits,
  }) = SaveDraftShoppingList;

  const factory NewListEvent.reset() = ResetNewList;
}
