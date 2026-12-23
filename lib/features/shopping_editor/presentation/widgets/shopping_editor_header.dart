
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditorHeader extends StatelessWidget {
  const ShoppingEditorHeader({
    super.key,
    required this.shoppingList,
  });

  final ShoppingList shoppingList;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        16.w,
        14.h,
        16.w,
        0.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.cream,
        border: Border(
          left: BorderSide(
            color: AppColors.outline,
            width: 1.w,
          ),
          right: BorderSide(
            color: AppColors.outline,
            width: 1.w,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back to Dashboard
          InkWell(
            onTap: () => context.goNamed('home'),
            borderRadius: BorderRadius.circular(6.r),
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 4.h,
                horizontal: 2.w,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.arrow_back,
                    size: 17.sp,
                    color: AppColors.ink,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Dashboard',
                    style: textTheme.labelLarge?.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),

        

          // Shopping list name
          Text(
            shoppingList.name,
            style: textTheme.headlineMedium?.copyWith(
              fontSize: 30.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
              height: 1.15,
              letterSpacing: -1.2,
            ),
          ),

          SizedBox(height: 8.h),

          // Created date
          Text(
            'Created ${DateFormat('MMM d, yyyy').format(shoppingList.createdAt)}',
            style: textTheme.bodyMedium?.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.mutedInk,
            ),
          ),
        ],
      ),
    );
  }
}
