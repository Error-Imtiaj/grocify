
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';

import 'package:grocify/features/shopping_lists/presentation/widgets/product_form_card.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/product_list_card.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/list_name_field.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/shopping_list_summary_card.dart';

import 'package:grocify/features/shopping_lists/presentation/dialogs/edit_product_sheet.dart';
import 'package:grocify/features/shopping_lists/presentation/dialogs/delete_product_dialog.dart';

class NewListScreen extends StatefulWidget {
  const NewListScreen({super.key});

  @override
  State<NewListScreen> createState() => _NewListScreenState();
}

class _DraftProduct {
  const _DraftProduct({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.category,
    required this.unitPrice,
  });

  final String name;
  final double quantity;
  final String unit;
  final String category;
  final double unitPrice;

  double get totalPrice => quantity * unitPrice;

  _DraftProduct copyWith({
    String? name,
    double? quantity,
    String? unit,
    String? category,
    double? unitPrice,
  }) {
    return _DraftProduct(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      category: category ?? this.category,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }
}

class _NewListScreenState extends State<NewListScreen> {
  final TextEditingController _listNameController =
      TextEditingController();

  final List<_DraftProduct> _products = [];

  // Temporary currency until connected to AppSettingsBloc.
  static const String _currencyCode = 'USD';
  static const String _currencySymbol = '\$';

  double get _estimatedTotal {
    return _products.fold(
      0,
      (total, product) => total + product.totalPrice,
    );
  }

  @override
  void dispose() {
    _listNameController.dispose();
    super.dispose();
  }

  void _addProduct({
    required String name,
    required double quantity,
    required String unit,
    required String category,
    required double unitPrice,
  }) {
    setState(() {
      _products.add(
        _DraftProduct(
          name: name,
          quantity: quantity,
          unit: unit,
          category: category,
          unitPrice: unitPrice,
        ),
      );
    });
  }

  void _editProduct(int index) {
    final product = _products[index];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return EditProductSheet(
          name: product.name,
          quantity: product.quantity,
          unit: product.unit,
          category: product.category,
          unitPrice: product.unitPrice,
          currencyCode: _currencyCode,
          onUpdate: ({
            required name,
            required quantity,
            required unit,
            required category,
            required unitPrice,
          }) {
            setState(() {
              _products[index] = product.copyWith(
                name: name,
                quantity: quantity,
                unit: unit,
                category: category,
                unitPrice: unitPrice,
              );
            });
          },
        );
      },
    );
  }

  void _deleteProduct(int index) {
    final product = _products[index];

    DeleteProductDialog.show(
      context,
      productName: product.name,
      onConfirm: () {
        if (!mounted) return;

        setState(() {
          _products.removeAt(index);
        });
      },
    );
  }

  void _saveList() {
    final listName = _listNameController.text.trim();

    if (listName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a shopping list name.'),
        ),
      );
      return;
    }

    if (_products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one product.'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'The database save action will be connected next.',
        ),
      ),
    );
  }

  String _formatPrice(double amount) {
    return '$_currencySymbol${amount.toStringAsFixed(2)}';
  }

  List<ProductListTileData> get _productTileData {
    return _products.map((product) {
      return ProductListTileData(
        name: product.name,
        quantity: product.quantity,
        unit: product.unit,
        category: product.category,
        price: _formatPrice(product.totalPrice),
        unitPrice: _formatPrice(product.unitPrice),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: const GrocifyAppBar(),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20.w,
            14.h,
            20.w,
            28.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create your shopping list',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontSize: 23.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 5.h),

              Text(
                'Give your trip a name, then add what you need.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  color: colors.onSurfaceVariant,
                ),
              ),

              SizedBox(height: 17.h),

              // // List name
              // ListNameField(
              //   controller: _listNameController,
              // ),

              SizedBox(height: 16.h),

              // Product entry form
              ProductFormCard(
                currencyCode: _currencyCode,
                onAddProduct: _addProduct,
              ),

              SizedBox(height: 16.h),

              // Product list
              ProductListCard(
                products: _productTileData,
                estimatedTotal: _formatPrice(_estimatedTotal),
                onEditProduct: _editProduct,
                onDeleteProduct: _deleteProduct,
                onSave: _saveList,
              ),

              SizedBox(height: 16.h),

              // Summary
              ShoppingListSummaryCard(
                productCount: _products.length,
                estimatedTotal: _formatPrice(_estimatedTotal),
                currencyCode: _currencyCode,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
