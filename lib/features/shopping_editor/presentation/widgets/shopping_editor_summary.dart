import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grocify/core/theme/app_colors.dart';

class ShoppingEditorSummary extends StatelessWidget {
  const ShoppingEditorSummary({
    super.key,
    required this.estimatedTotalText,
    required this.checkedItemCount,
    required this.totalItemCount,
    required this.onDownloadPdf,
  });

  /// Already formatted using the currently selected display currency.
  final String estimatedTotalText;

  final int checkedItemCount;
  final int totalItemCount;
  final VoidCallback onDownloadPdf;

  double get progress {
    if (totalItemCount == 0) return 0;
    return (checkedItemCount / totalItemCount).clamp(0.0, 1.0);
  }

  int get progressPercentage => (progress * 100).round();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Download PDF button
          Align(
            alignment: Alignment.centerLeft,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onDownloadPdf,
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC8F45D),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: const Color(0xFF212419),
                      width: 1.3.w,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF212419),
                        offset: Offset(3.w, 3.h),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.download,
                        size: 17.sp,
                        color: const Color(0xFF212419),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'Download PDF',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF212419),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20.h),

          // Estimated total card
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.outline, width: 1.1.w),
              boxShadow: [
                BoxShadow(
                  color: AppColors.outline,
                  offset: Offset(3.w, 4.h),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 25.w,
                      height: 25.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE8BE),
                        borderRadius: BorderRadius.circular(7.r),
                        border: Border.all(
                          color: AppColors.outline,
                          width: 0.9.w,
                        ),
                      ),
                      child: Icon(
                        Icons.account_balance_wallet_outlined,
                        size: 14.sp,
                        color: AppColors.ink,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Estimated total',
                      style: textTheme.labelLarge?.copyWith(
                        fontSize: 10.5.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 3.h),

                Text(
                  estimatedTotalText,
                  style: textTheme.headlineMedium?.copyWith(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                    letterSpacing: -0.9,
                    height: 1.1,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  'Includes all items on this list',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.mutedInk,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 13.h),

          // Shopping progress card
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(17.r),
              border: Border.all(color: AppColors.outline, width: 1.1.w),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shopping progress',
                  style: textTheme.titleSmall?.copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),

                SizedBox(height: 12.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$checkedItemCount/$totalItemCount items checked',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11.sp,
                        color: AppColors.mutedInk,
                      ),
                    ),
                    Text(
                      '$progressPercentage%',
                      style: textTheme.labelLarge?.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    height: 7.h,
                    decoration: BoxDecoration(
                      color: AppColors.track,
                      border: Border.all(
                        color: AppColors.outline,
                        width: 0.8.w,
                      ),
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
        ],
      ),
    );
  }
}
