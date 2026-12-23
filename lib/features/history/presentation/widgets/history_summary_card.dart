import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/theme/app_colors.dart';

class HistorySummaryCard extends StatelessWidget {
  const HistorySummaryCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.iconBackground,
  });

  final IconData icon;
  final String title;
  final String value;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 9.h),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(color: AppColors.outline, width: 1.w),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 25.r,
                height: 25.r,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(7.r),
                  border: Border.all(color: AppColors.outline, width: 0.9),
                ),
                child: Icon(icon, size: 15.r, color: AppColors.ink),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),
              ),
            ],
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 21.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              height: 1,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
