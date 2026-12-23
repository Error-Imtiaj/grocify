
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShoppingListSummaryCard extends StatelessWidget {
  const ShoppingListSummaryCard({
    super.key,
    required this.productCount,
    required this.estimatedTotal,
    this.currencyCode,
  });

  final int productCount;
  final String estimatedTotal;
  final String? currencyCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(
          color: colors.outline,
          width: 2.w,
        ),
        borderRadius: BorderRadius.circular(16.r),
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
            'LIST SUMMARY',
            style: theme.textTheme.labelSmall?.copyWith(
              fontSize: 10.sp,
              letterSpacing: 1.1,
              color: colors.onSurfaceVariant,
            ),
          ),

          SizedBox(height: 13.h),

          Row(
            children: [
              Expanded(
                child: _SummaryItem(
                  icon: Icons.shopping_basket_outlined,
                  label: 'Products',
                  value: productCount.toString(),
                ),
              ),
              Container(
                width: 1,
                height: 39.h,
                color: colors.outlineVariant,
              ),
              Expanded(
                child: _SummaryItem(
                  icon: Icons.payments_outlined,
                  label: 'Estimated total',
                  value: estimatedTotal,
                ),
              ),
            ],
          ),

          SizedBox(height: 13.h),

          ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: LinearProgressIndicator(
              value: productCount == 0 ? 0 : 1,
              minHeight: 6.h,
              backgroundColor: colors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(
                colors.primary,
              ),
            ),
          ),

          SizedBox(height: 7.h),

          Text(
            productCount == 0
                ? 'Start adding products to your list.'
                : '$productCount ${productCount == 1 ? 'product' : 'products'} added to your list.',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 10.sp,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        children: [
          Icon(
            icon,
            size: 21.sp,
            color: colors.onSurfaceVariant,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 10.sp,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
