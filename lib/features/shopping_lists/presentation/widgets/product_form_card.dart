
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_categories.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_units.dart';

class ProductFormCard extends StatefulWidget {
  const ProductFormCard({
    super.key,
    required this.currencyCode,
    required this.onAddProduct,
  });

  final String currencyCode;

  final void Function({
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) onAddProduct;

  @override
  State<ProductFormCard> createState() => _ProductFormCardState();
}

class _ProductFormCardState extends State<ProductFormCard> {
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _priceController = TextEditingController();

  String _unit = ProductUnits.defaultUnit;
  String _category = ProductCategories.defaultCategory;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _addProduct() {
    final name = _nameController.text.trim();
    final quantity = double.tryParse(_quantityController.text.trim());
    final price = double.tryParse(_priceController.text.trim());

    if (name.isEmpty || quantity == null || quantity <= 0 ||
        price == null || price < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid name, quantity and unit price.'),
        ),
      );
      return;
    }

    widget.onAddProduct(
      name: name,
      quantity: quantity,
      unit: _unit,
      category: _category,
      unitPrice: price,
    );

    _nameController.clear();
    _quantityController.text = '1';
    _priceController.clear();

    setState(() {
      _unit = ProductUnits.defaultUnit;
      _category = ProductCategories.defaultCategory;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(
          color: colors.outline,
          width: 2.w,
        ),
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.onSurface.withAlpha(35),
            offset: Offset(3.w, 4.h),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('List name'),
          SizedBox(height: 5.h),
          _textField(
            controller: _listNameController,
            hint: 'e.g. Weekly groceries',
          ),
          SizedBox(height: 20.h),

          Text(
            'Add a product',
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 13.h),

          _fieldLabel('Product name'),
          SizedBox(height: 5.h),
          _textField(
            controller: _nameController,
            hint: 'e.g. Avocados',
          ),
          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: _fieldLabel('Quantity'),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _fieldLabel('Unit'),
              ),
            ],
          ),
          SizedBox(height: 5.h),

          Row(
            children: [
              Expanded(
                child: _textField(
                  controller: _quantityController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _dropdown<String>(
                  value: _unit,
                  items: ProductUnits.all,
                  onChanged: (value) {
                    if (value != null) setState(() => _unit = value);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: _fieldLabel('Unit price (${widget.currencyCode})'),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _fieldLabel('Category'),
              ),
            ],
          ),
          SizedBox(height: 5.h),

          Row(
            children: [
              Expanded(
                child: _textField(
                  controller: _priceController,
                  hint: '0.00',
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _dropdown<String>(
                  value: _category,
                  items: ProductCategories.names,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _category = value);
                    }
                  },
                  itemBuilder: (value) {
                    final category =
                        ProductCategories.getByName(value);
                    return Row(
                      children: [
                        Icon(
                          category.icon,
                          size: 17.sp,
                          color: colors.onSurface,
                        ),
                        SizedBox(width: 7.w),
                        Flexible(child: Text(value)),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 11.h),

          SizedBox(
            width: double.infinity,
            height: 39.h,
            child: ElevatedButton.icon(
              onPressed: _addProduct,
              icon: Icon(Icons.add, size: 17.sp),
              label: Text(
                'Add product',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lime,
                foregroundColor: AppColors.onLime,
                elevation: 0,
                side: BorderSide(
                  color: colors.outline,
                  width: 1.5.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // The list-name controller is kept separate from the product name.
  final TextEditingController _listNameController =
      TextEditingController(text: 'weekly');

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    String? hint,
    TextInputType? keyboardType,
  }) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 36.h,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 11.sp,
            color: colors.onSurfaceVariant,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 9.w,
            vertical: 7.h,
          ),
          filled: true,
          fillColor: colors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11.r),
            borderSide: BorderSide(color: colors.outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11.r),
            borderSide: BorderSide(
              color: colors.outline,
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11.r),
            borderSide: BorderSide(
              color: colors.primary,
              width: 1.5.w,
            ),
          ),
        ),
      ),
    );
  }

  Widget _dropdown<T>({
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    Widget Function(T value)? itemBuilder,
  }) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 36.h,
      child: DropdownButtonFormField<T>(
        initialValue: value,
        isExpanded: true,
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          size: 19.sp,
        ),
        style: TextStyle(
          fontSize: 11.sp,
          color: colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 9.w,
            vertical: 5.h,
          ),
          filled: true,
          fillColor: colors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11.r),
            borderSide: BorderSide(color: colors.outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11.r),
            borderSide: BorderSide(color: colors.outline),
          ),
        ),
        items: items.map((item) {
          return DropdownMenuItem<T>(
            value: item,
            child: itemBuilder != null
                ? itemBuilder(item)
                : Text(item.toString()),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
