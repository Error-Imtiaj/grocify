
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_categories.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_units.dart';

class EditProductSheet extends StatefulWidget {
  const EditProductSheet({
    super.key,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.category,
    required this.unitPrice,
    required this.currencyCode,
    required this.onUpdate,
  });

  final String name;
  final double quantity;
  final String unit;
  final String category;
  final double unitPrice;
  final String currencyCode;

  final void Function({
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) onUpdate;

  @override
  State<EditProductSheet> createState() => _EditProductSheetState();
}

class _EditProductSheetState extends State<EditProductSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;

  late String _selectedUnit;
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.name);
    _quantityController = TextEditingController(
      text: widget.quantity.toString(),
    );
    _priceController = TextEditingController(
      text: widget.unitPrice.toStringAsFixed(2),
    );

    _selectedUnit = widget.unit;
    _selectedCategory = widget.category;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _updateProduct() {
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
          content: Text('Please enter valid product information.'),
        ),
      );
      return;
    }

    widget.onUpdate(
      name: name,
      quantity: quantity,
      unit: _selectedUnit,
      category: _selectedCategory,
      unitPrice: price,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Container(
        padding: EdgeInsets.fromLTRB(
          20.w,
          12.h,
          20.w,
          20.h,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(22.r),
          ),
          border: Border.all(
            color: colors.outline,
            width: 2.w,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: colors.onSurfaceVariant.withAlpha(100),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),

              SizedBox(height: 18.h),

              Text(
                'Edit product',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 18.h),

              _label('Product name'),
              SizedBox(height: 6.h),
              _textField(
                controller: _nameController,
                hint: 'Product name',
              ),

              SizedBox(height: 13.h),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Quantity'),
                        SizedBox(height: 6.h),
                        _textField(
                          controller: _quantityController,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Unit'),
                        SizedBox(height: 6.h),
                        _dropdown<String>(
                          value: _selectedUnit,
                          items: ProductUnits.all,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedUnit = value);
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
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Unit price (${widget.currencyCode})'),
                        SizedBox(height: 6.h),
                        _textField(
                          controller: _priceController,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Category'),
                        SizedBox(height: 6.h),
                        _dropdown<String>(
                          value: _selectedCategory,
                          items: ProductCategories.names,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedCategory = value;
                              });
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
                                SizedBox(width: 6.w),
                                Flexible(
                                  child: Text(
                                    value,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 22.h),

              SizedBox(
                width: double.infinity,
                height: 46.h,
                child: ElevatedButton.icon(
                  onPressed: _updateProduct,
                  icon: Icon(
                    Icons.check,
                    size: 18.sp,
                  ),
                  label: Text(
                    'Update product',
                    style: TextStyle(
                      fontSize: 13.sp,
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
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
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
      height: 42.h,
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
            horizontal: 11.w,
            vertical: 9.h,
          ),
          filled: true,
          fillColor: colors.surface,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: colors.outline,
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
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
      height: 42.h,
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
            vertical: 8.h,
          ),
          filled: true,
          fillColor: colors.surface,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: colors.outline,
              width: 1.w,
            ),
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
