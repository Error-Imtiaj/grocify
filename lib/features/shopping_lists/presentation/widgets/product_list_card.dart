
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/product_list_tile.dart';

class ProductListTileData {
  const ProductListTileData({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.category,
    required this.price,
    required this.unitPrice,
  });

  final String name;
  final double quantity;
  final String unit;
  final String category;
  final String price;
  final String unitPrice;
}

class ProductListCard extends StatelessWidget {
  const ProductListCard({
    super.key,
    required this.products,
    required this.estimatedTotal,
    required this.onEditProduct,
    required this.onDeleteProduct,
    required this.onSave,
  });

  final List<ProductListTileData> products;
  final String estimatedTotal;

  final ValueChanged<int> onEditProduct;
  final ValueChanged<int> onDeleteProduct;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(17.w),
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
          Text(
            'Your products (${products.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: 12.h),

          if (products.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Center(
                child: Text(
                  'No products added yet.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            )
          else
            ...List.generate(products.length, (index) {
              final product = products[index];

              return ProductListTile(
                name: product.name,
                quantity: product.quantity,
                unit: product.unit,
                category: product.category,
                price: product.price,
                unitPrice: product.unitPrice,
                onEdit: () => onEditProduct(index),
                onDelete: () => onDeleteProduct(index),
              );
            }),

          SizedBox(height: 9.h),

          Divider(
            color: colors.outlineVariant,
            thickness: 1,
            height: 15.h,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Estimated total',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 12.sp,
                ),
              ),
              Text(
                estimatedTotal,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          SizedBox(height: 13.h),

          SizedBox(
            width: double.infinity,
            height: 38.h,
            child: ElevatedButton.icon(
              onPressed: products.isEmpty ? null : onSave,
              icon: Icon(
                Icons.check,
                size: 15.sp,
              ),
              label: Text(
                'Save shopping list',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lime,
                foregroundColor: AppColors.onLime,
                disabledBackgroundColor:
                    colors.surfaceContainerHighest,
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
}
