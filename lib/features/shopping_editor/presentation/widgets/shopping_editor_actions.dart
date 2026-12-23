
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grocify/core/theme/app_colors.dart';

class ShoppingEditorActions extends StatelessWidget {
  const ShoppingEditorActions({
    super.key,
    required this.onAddProduct,
    required this.onRenameList,
    required this.onDeleteList,
  });

  final VoidCallback onAddProduct;
  final VoidCallback onRenameList;
  final VoidCallback onDeleteList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 5.h, 16.w, 16.h),
      child: Row(
        children: [
          Expanded(
            flex: 11,
            child: _ActionButton(
              label: 'Add product',
              icon: Icons.add,
              backgroundColor: AppColors.lime,
              onPressed: onAddProduct,
              hasShadow: true,
            ),
          ),
          SizedBox(width: 7.w),
          Expanded(
            flex: 10,
            child: _ActionButton(
              label: 'Rename list',
              icon: Icons.edit_outlined,
              backgroundColor: AppColors.paper,
              onPressed: onRenameList,
            ),
          ),
          SizedBox(width: 7.w),
          Expanded(
            flex: 9,
            child: _ActionButton(
              label: 'Delete list',
              icon: Icons.delete_outline,
              backgroundColor: AppColors.paper,
              onPressed: onDeleteList,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.onPressed,
    this.hasShadow = false,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final VoidCallback onPressed;
  final bool hasShadow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          height: 38.h,
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: AppColors.outline,
              width: 1.w,
            ),
            boxShadow: hasShadow
                ? [
                    BoxShadow(
                      color: AppColors.outline,
                      offset: Offset(2.w, 3.h),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13.sp,
                color: AppColors.ink,
              ),
              SizedBox(width: 4.w),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: textTheme.labelMedium?.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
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
}
