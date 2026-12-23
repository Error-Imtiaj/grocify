import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/history/presentation/bloc/history_state.dart';

class CompletedListCard extends StatelessWidget {
  const CompletedListCard({
    super.key,
    required this.entry,
    required this.price,
    required this.onTap,
  });

  final HistoryListEntry entry;
  final String price;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final list = entry.shoppingList;
    final totals = entry.totals;

    final progress = totals.itemCount == 0
        ? 0.0
        : (totals.purchasedCount / totals.itemCount).clamp(0.0, 1.0);

    final date = list.completedAt ?? list.updatedAt;

    final dateText = DateFormat('MMM d, yyyy').format(date);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17.r),
        child: Container(
          padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 11.h),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(17.r),
            border: Border.all(color: AppColors.outline, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.outline,
                offset: Offset(0, 3.h),
                blurRadius: 0,
              ),
              BoxShadow(
                color: AppColors.outline,
                offset: Offset(3.w, 3.h),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 34.r,
                    height: 34.r,
                    decoration: BoxDecoration(
                      color: AppColors.fresh,
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: AppColors.outline, width: 1),
                    ),
                    child: Icon(
                      Icons.eco_outlined,
                      size: 19.r,
                      color: AppColors.ink,
                    ),
                  ),
                  SizedBox(width: 9.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          list.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: colors.onSurface,
                              ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          dateText,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontSize: 10.sp,
                              ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        'Estimate',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.arrow_forward,
                    size: 17.r,
                    color: colors.onSurface,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${totals.purchasedCount}/${totals.itemCount} items checked',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w500,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                  Text(
                    '${(progress * 100).round()}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Container(
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: AppColors.track,
                    border: Border.all(color: AppColors.outline, width: 0.8),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: progress,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.progress,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                      ),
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
