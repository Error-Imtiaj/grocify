
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

typedef ShoppingItemPriceFormatter = String Function({
  required ShoppingItem item,
  required ShoppingList shoppingList,
  required AppSettingsState settings,
  required bool perUnit,
});

class ShoppingEditorItemsSection extends StatelessWidget {
  const ShoppingEditorItemsSection({
    super.key,
    required this.shoppingList,
    required this.items,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    required this.priceFormatter,
  });

  final ShoppingList shoppingList;
  final List<ShoppingItem> items;

  final ValueChanged<ShoppingItem> onToggle;
  final ValueChanged<ShoppingItem> onEdit;
  final ValueChanged<ShoppingItem> onDelete;

  /// Converts the stored list currency into the currently selected
  /// display currency using the app's existing exchange-rate logic.
  final ShoppingItemPriceFormatter priceFormatter;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsBloc, AppSettingsState>(
      builder: (context, settings) {
        final remainingItems =
            items.where((item) => !item.isPurchased).toList();

        final purchasedItems =
            items.where((item) => item.isPurchased).toList();

        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 20.h),
          child: Column(
            children: [
              _ItemsCard(
                title: 'Remaining',
                items: remainingItems,
                shoppingList: shoppingList,
                settings: settings,
                priceFormatter: priceFormatter,
                onToggle: onToggle,
                onEdit: onEdit,
                onDelete: onDelete,
              ),
              if (purchasedItems.isNotEmpty) ...[
                SizedBox(height: 16.h),
                _ItemsCard(
                  title: 'Purchased',
                  items: purchasedItems,
                  shoppingList: shoppingList,
                  settings: settings,
                  priceFormatter: priceFormatter,
                  onToggle: onToggle,
                  onEdit: onEdit,
                  onDelete: onDelete,
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ItemsCard extends StatelessWidget {
  const _ItemsCard({
    required this.title,
    required this.items,
    required this.shoppingList,
    required this.settings,
    required this.priceFormatter,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final String title;
  final List<ShoppingItem> items;
  final ShoppingList shoppingList;
  final AppSettingsState settings;
  final ShoppingItemPriceFormatter priceFormatter;
  final ValueChanged<ShoppingItem> onToggle;
  final ValueChanged<ShoppingItem> onEdit;
  final ValueChanged<ShoppingItem> onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 10.h),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(
          color: AppColors.outline,
          width: 1.1.w,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.outline,
            offset: Offset(3.w, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title (${items.length})',
            style: textTheme.titleMedium?.copyWith(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          SizedBox(height: 5.h),
          if (items.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 18.h),
              child: Center(
                child: Text(
                  title == 'Remaining'
                      ? 'All items have been purchased.'
                      : 'No purchased items yet.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.mutedInk,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            )
          else
            ...List.generate(items.length, (index) {
              final item = items[index];

              return Column(
                children: [
                  _ShoppingItemRow(
                    item: item,
                    shoppingList: shoppingList,
                    settings: settings,
                    priceFormatter: priceFormatter,
                    onToggle: () => onToggle(item),
                    onEdit: () => onEdit(item),
                    onDelete: () => onDelete(item),
                  ),
                  if (index != items.length - 1)
                    Divider(
                      height: 1.h,
                      thickness: 0.8,
                      color: AppColors.divider,
                    ),
                ],
              );
            }),
        ],
      ),
    );
  }
}

class _ShoppingItemRow extends StatelessWidget {
  const _ShoppingItemRow({
    required this.item,
    required this.shoppingList,
    required this.settings,
    required this.priceFormatter,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final ShoppingItem item;
  final ShoppingList shoppingList;
  final AppSettingsState settings;
  final ShoppingItemPriceFormatter priceFormatter;

  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final category = _categoryStyle(item.category);

    final totalPrice = priceFormatter(
      item: item,
      shoppingList: shoppingList,
      settings: settings,
      perUnit: false,
    );

    final unitPrice = priceFormatter(
      item: item,
      shoppingList: shoppingList,
      settings: settings,
      perUnit: true,
    );

    final quantityText = _quantityText(item);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Purchased checkbox
          SizedBox(
            width: 20.w,
            child: InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(7.r),
              child: Container(
                width: 19.w,
                height: 19.w,
                margin: EdgeInsets.only(left: 1.w),
                decoration: BoxDecoration(
                  color: item.isPurchased
                      ? AppColors.lime
                      : AppColors.paper,
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(
                    color: AppColors.outline,
                    width: 1.w,
                  ),
                ),
                child: item.isPurchased
                    ? Icon(
                        Icons.check,
                        size: 14.sp,
                        color: AppColors.ink,
                      )
                    : null,
              ),
            ),
          ),

          SizedBox(width: 10.w),

          // Category icon
          Container(
            width: 29.w,
            height: 29.w,
            decoration: BoxDecoration(
              color: category.background,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: AppColors.outline,
                width: 0.9.w,
              ),
            ),
            child: Icon(
              category.icon,
              size: 15.sp,
              color: AppColors.ink,
            ),
          ),

          SizedBox(width: 9.w),

          // Product information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                    decoration: item.isPurchased
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: AppColors.ink,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '$quantityText · ${item.category ?? 'Other'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 10.sp,
                    color: AppColors.mutedInk,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  '$unitPrice/unit',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 10.sp,
                    color: AppColors.mutedInk,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 5.w),

          // Total price
          SizedBox(
            width: 58.w,
            child: Text(
              totalPrice,
              maxLines: 1,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
                decoration: item.isPurchased
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
          ),

          SizedBox(width: 7.w),

          // Edit button
          _SmallIconButton(
            icon: Icons.edit_outlined,
            onTap: onEdit,
          ),

          SizedBox(width: 5.w),

          // Delete button
          _SmallIconButton(
            icon: Icons.delete_outline,
            onTap: onDelete,
          ),
        ],
      ),
    );
  }

  String _quantityText(ShoppingItem item) {
    final quantity = item.quantity == item.quantity.roundToDouble()
        ? item.quantity.toInt().toString()
        : item.quantity.toString();

    return [
      quantity,
      if (item.unit != null && item.unit!.trim().isNotEmpty)
        item.unit!.trim(),
    ].join(' ');
  }

  _CategoryStyle _categoryStyle(String? value) {
    switch (value?.toLowerCase()) {
      case 'produce':
        return _CategoryStyle(
          background: const Color(0xFFDDF2B9),
          icon: Icons.eco_outlined,
        );
      case 'dairy':
      case 'dairy & eggs':
        return _CategoryStyle(
          background: const Color(0xFFDCEBFA),
          icon: Icons.local_drink_outlined,
        );
      case 'meat':
      case 'seafood':
        return _CategoryStyle(
          background: const Color(0xFFF9DADA),
          icon: Icons.set_meal_outlined,
        );
      case 'pantry':
        return _CategoryStyle(
          background: const Color(0xFFFFE8BE),
          icon: Icons.inventory_2_outlined,
        );
      case 'bakery':
        return _CategoryStyle(
          background: const Color(0xFFFFE8BE),
          icon: Icons.bakery_dining_outlined,
        );
      case 'drinks':
        return _CategoryStyle(
          background: const Color(0xFFDCEBFA),
          icon: Icons.local_cafe_outlined,
        );
      default:
        return _CategoryStyle(
          background: AppColors.soft,
          icon: Icons.shopping_basket_outlined,
        );
    }
  }
}

class _SmallIconButton extends StatelessWidget {
  const _SmallIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: SizedBox(
        width: 23.w,
        height: 30.h,
        child: Icon(
          icon,
          size: 14.sp,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

class _CategoryStyle {
  const _CategoryStyle({
    required this.background,
    required this.icon,
  });

  final Color background;
  final IconData icon;
}
