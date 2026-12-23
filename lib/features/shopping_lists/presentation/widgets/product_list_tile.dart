
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/presentation/utils/product_categories.dart';

class ProductListTile extends StatelessWidget {
  const ProductListTile({
    super.key,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.category,
    required this.price,
    required this.unitPrice,
    required this.onEdit,
    required this.onDelete,
  });

  final String name;
  final double quantity;
  final String unit;
  final String category;
  final String price;
  final String unitPrice;

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final categoryData = ProductCategories.getByName(category);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 9.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colors.outlineVariant,
            width: 0.8,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 30.w,
            height: 30.w,
            decoration: BoxDecoration(
              color: categoryData.color,
              border: Border.all(
                color: colors.outline,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(7.r),
            ),
            child: Icon(
              categoryData.icon,
              size: 17.sp,
              color: AppColors.ink,
            ),
          ),
          SizedBox(width: 9.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '$quantity $unit · $category',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 10.sp,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  '$unitPrice/unit',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 10.sp,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 5.w),
          Text(
            price,
            style: theme.textTheme.labelLarge?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 5.w),
          IconButton(
            onPressed: onEdit,
            visualDensity: VisualDensity.compact,
            constraints: BoxConstraints(
              minWidth: 26.w,
              minHeight: 30.h,
            ),
            padding: EdgeInsets.zero,
            icon: Icon(
              Icons.edit_outlined,
              size: 16.sp,
            ),
          ),
          IconButton(
            onPressed: onDelete,
            visualDensity: VisualDensity.compact,
            constraints: BoxConstraints(
              minWidth: 26.w,
              minHeight: 30.h,
            ),
            padding: EdgeInsets.zero,
            icon: Icon(
              Icons.delete_outline,
              size: 17.sp,
            ),
          ),
        ],
      ),
    );
  }
}
