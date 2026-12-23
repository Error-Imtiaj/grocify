
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/settings/app_currency.dart';

import 'package:grocify/features/shopping_editor/presentation/widgets/editor_bottom_sheet.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_event.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditorProductSheet {
  const ShoppingEditorProductSheet._();

  static Future<void> show(
    BuildContext context, {
    required ShoppingList list,
    ShoppingItem? item,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
     
      builder: (_) => _ProductSheet(
        list: list,
        item: item,
      ),
    );
  }
}

class _ProductSheet extends StatefulWidget {
  const _ProductSheet({
    required this.list,
    this.item,
  });

  final ShoppingList list;
  final ShoppingItem? item;

  @override
  State<_ProductSheet> createState() => _ProductSheetState();
}

class _ProductSheetState extends State<_ProductSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;

  late String _selectedUnit;
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();

    final item = widget.item;
    final currency = AppCurrency.fromCode(widget.list.currencyCode);
    final factor = currency.decimalDigits == 0 ? 1 : 100;

    _nameController = TextEditingController(
      text: item?.name ?? '',
    );

    _quantityController = TextEditingController(
      text: item?.quantity.toString() ?? '1',
    );

    _priceController = TextEditingController(
      text: item == null
          ? ''
          : (item.estimatedPriceMinor / factor)
              .toStringAsFixed(currency.decimalDigits),
    );

    _selectedUnit = item?.unit ?? 'piece';
    _selectedCategory = item?.category ?? 'Produce';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final quantity = double.tryParse(_quantityController.text.trim());
    final price = double.tryParse(_priceController.text.trim());

    if (name.isEmpty ||
        quantity == null ||
        quantity <= 0 ||
        price == null ||
        price < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid product details.'),
        ),
      );
      return;
    }

    final currency = AppCurrency.fromCode(widget.list.currencyCode);
    final factor = currency.decimalDigits == 0 ? 1 : 100;
    final priceMinor = (price * factor).round();

    final bloc = context.read<ShoppingItemBloc>();
    final item = widget.item;

    if (item == null) {
      bloc.add(
        ShoppingItemEvent.add(
          listId: widget.list.id,
          name: name,
          quantity: quantity,
          unit: _selectedUnit,
          category: _selectedCategory,
          estimatedPriceMinor: priceMinor,
        ),
      );
    } else {
      bloc.add(
        ShoppingItemEvent.update(
          item: item.copyWith(
            name: name,
            quantity: quantity,
            unit: _selectedUnit,
            category: _selectedCategory,
            estimatedPriceMinor: priceMinor,
            updatedAt: DateTime.now(),
          ),
        ),
      );
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final currency = AppCurrency.fromCode(widget.list.currencyCode);
    final isEditing = widget.item != null;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: EditorBottomSheet(
        title: isEditing ? 'Edit product' : 'Add a product',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const EditorFieldLabel('Product name'),
            EditorTextField(
              controller: _nameController,
              hintText: 'e.g. Avocados',
              textCapitalization: TextCapitalization.sentences,
            ),

            SizedBox(height: 13.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditorFieldLabel('Quantity'),
                      EditorTextField(
                        controller: _quantityController,
                        hintText: '1',
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditorFieldLabel('Unit'),
                      EditorDropdownField(
                        value: _selectedUnit,
                        items: const [
                          'piece',
                          'packet',
                          'bottle',
                          'kg',
                          'g',
                          'litre',
                          'pack',
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            _selectedUnit = value;
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 13.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EditorFieldLabel('Unit price (${currency.code})'),
                      EditorTextField(
                        controller: _priceController,
                        hintText: '0.00',
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const EditorFieldLabel('Category'),
                      EditorDropdownField(
                        value: _selectedCategory,
                        items: const [
                          'Produce',
                          'Dairy',
                          'Pantry',
                          'Meat',
                          'Bakery',
                          'Drinks',
                          'Other',
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            _selectedCategory = value;
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 14.h),

            EditorPrimaryButton(
              label: isEditing ? 'Save changes' : 'Add product',
              icon: isEditing ? Icons.check : Icons.add,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
