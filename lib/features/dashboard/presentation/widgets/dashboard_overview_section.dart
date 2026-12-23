import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grocify/core/settings/app_currency.dart';
import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_event.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_state.dart';
import 'package:intl/intl.dart';

class DashboardOverviewSection extends StatelessWidget {
  const DashboardOverviewSection({
    super.key,
    required this.onOpenList,
    required this.onViewHistory,
  });

  final ValueChanged<String> onOpenList;
  final VoidCallback onViewHistory;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardOverviewBloc, DashboardOverviewState>(
      builder: (context, state) {
        if (state.status == DashboardOverviewStatus.initial ||
            state.status == DashboardOverviewStatus.loading) {
          return const _DashboardLoading();
        }

        if (state.status == DashboardOverviewStatus.failure) {
          return _DashboardError(
            message: state.errorMessage ?? 'Could not load dashboard.',
            onRetry: () {
              context.read<DashboardOverviewBloc>().add(
                const RefreshDashboardOverview(),
              );
            },
          );
        }

        if (state.activeListCount == 0) {
          return const _DashboardEmptyState();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Active lists',
                    value: '${state.activeListCount}',
                    icon: Icons.shopping_bag_outlined,
                    iconBackground: AppColors.fresh,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _StatCard(
                    title: 'Estimated total',
                    value: _formatTotal(
                      state.estimatedTotalMinor,
                      state.estimatedTotalCurrencyCode,
                    ),
                    icon: Icons.account_balance_wallet_outlined,
                    iconBackground: AppColors.pantry,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            _OverallProgressCard(
              checked: state.purchasedItemCount,
              total: state.totalItemCount,
              percent: state.progressPercent,
            ),
            SizedBox(height: 22.h),
            Row(
              children: [
                Text(
                  'Recent lists',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: onViewHistory,
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onSurface,
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View history',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Icon(Icons.arrow_forward, size: 15.sp),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            ...state.recentLists.map(
              (overview) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _RecentListCard(
                  overview: overview,
                  onTap: () => onOpenList(overview.list.id),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatTotal(int minor, String? currencyCode) {
    if (currencyCode == null) return '—';

    final currency = AppCurrency.fromCode(currencyCode);
    final amount = minor / _minorUnitFactor(currency.decimalDigits);

    return NumberFormat.currency(
      name: currency.code,
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits,
    ).format(amount);
  }

  int _minorUnitFactor(int decimalDigits) {
    return decimalDigits == 0 ? 1 : 100;
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconBackground,
    this.valueFontSize = 22,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color iconBackground;
  final double valueFontSize;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 90.h,
      padding: EdgeInsets.all(11.r),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline, width: 1.w),
        borderRadius: BorderRadius.circular(17.r),
        boxShadow: [
          BoxShadow(
            color: colors.outline,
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
                  border: Border.all(color: AppColors.outline, width: 1.w),
                  borderRadius: BorderRadius.circular(7.r),
                ),
                child: Icon(icon, size: 14.sp, color: AppColors.onLime),
              ),
              SizedBox(width: 7.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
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
              color: colors.onSurface,
              fontSize: valueFontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverallProgressCard extends StatelessWidget {
  const _OverallProgressCard({
    required this.checked,
    required this.total,
    required this.percent,
  });

  final int checked;
  final int total;
  final int percent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final progress = total == 0 ? 0.0 : checked / total;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline, width: 1.3.w),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Container(
            width: 29.r,
            height: 29.r,
            decoration: BoxDecoration(
              color: const Color(0xFFE9DEFF),
              border: Border.all(color: AppColors.outline, width: 1.w),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(Icons.check, size: 17.sp, color: AppColors.onLime),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$checked/$total items checked',
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '$percent%',
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                _ProgressTrack(value: progress),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentListCard extends StatelessWidget {
  const _RecentListCard({required this.overview, required this.onTap});

  final DashboardListOverview overview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final list = overview.list;
    final totals = overview.totals;

    final percent = totals.itemCount == 0
        ? 0
        : ((totals.purchasedCount / totals.itemCount) * 100).round();

    final iconColors = [
      const Color(0xFFDFF3B0),
      const Color(0xFFFFE2B8),
      const Color(0xFFE9DEFF),
    ];

    final icons = [
      Icons.eco_outlined,
      Icons.restaurant_outlined,
      Icons.inventory_2_outlined,
    ];

    final index = overview.list.name.hashCode.abs() % iconColors.length;

    final displayCurrency = AppCurrency.fromCode(overview.displayCurrencyCode);

    final amount =
        overview.convertedEstimatedTotalMinor /
        (displayCurrency.decimalDigits == 0 ? 1 : 100);

    final price = NumberFormat.currency(
      name: displayCurrency.code,
      symbol: displayCurrency.symbol,
      decimalDigits: displayCurrency.decimalDigits,
    ).format(amount);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17.r),
        child: Container(
          padding: EdgeInsets.all(11.r),
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border.all(color: colors.outline, width: 1.w),
            borderRadius: BorderRadius.circular(17.r),
            boxShadow: [
              BoxShadow(
                color: colors.outline,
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
                    width: 37.r,
                    height: 37.r,
                    decoration: BoxDecoration(
                      color: iconColors[index],
                      border: Border.all(color: AppColors.outline, width: 1.w),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      icons[index],
                      size: 19.sp,
                      color: AppColors.onLime,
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
                          style: TextStyle(
                            color: colors.onSurface,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          DateFormat('MMM d, yyyy').format(list.updatedAt),
                          style: TextStyle(
                            color: colors.onSurfaceVariant,
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 7.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          color: colors.onSurface,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Estimate',
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 7.w),
                  Icon(
                    Icons.arrow_forward,
                    size: 16.sp,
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
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: TextStyle(
                      color: colors.onSurface,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              _ProgressTrack(
                value: totals.itemCount == 0
                    ? 0
                    : totals.purchasedCount / totals.itemCount,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressTrack extends StatelessWidget {
  const _ProgressTrack({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 9.h,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        border: Border.all(color: colors.outline, width: 1.w),
        borderRadius: BorderRadius.circular(20.r),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: value.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.progress,
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
      ),
    );
  }
}

class _DashboardEmptyState extends StatelessWidget {
  const _DashboardEmptyState();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline, width: 1.5.w),
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.outline,
            offset: Offset(3.w, 3.h),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.shopping_basket_outlined,
            size: 38.sp,
            color: colors.onSurfaceVariant,
          ),
          SizedBox(height: 10.h),
          Text(
            'Your dashboard is empty',
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            'Create your first shopping list to see your progress and recent lists here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 12.sp,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardLoading extends StatelessWidget {
  const _DashboardLoading();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 28.h),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline, width: 1.5.w),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurface),
          ),
          SizedBox(height: 8.h),
          TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
