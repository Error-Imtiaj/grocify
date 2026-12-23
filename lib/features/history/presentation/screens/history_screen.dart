import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_state.dart';
import 'package:intl/intl.dart';

import 'package:grocify/core/settings/app_currency.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/theme/app_colors.dart';

import 'package:grocify/features/history/presentation/bloc/history_bloc.dart';
import 'package:grocify/features/history/presentation/bloc/history_event.dart';
import 'package:grocify/features/history/presentation/bloc/history_state.dart';
import 'package:grocify/features/history/presentation/widgets/completed_list_card.dart';
import 'package:grocify/features/history/presentation/widgets/history_summary_card.dart';

import 'package:grocify/features/shopping_editor/presentation/utils/shopping_editor_currency.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_lists.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HistoryBloc(
        getShoppingLists: GetIt.instance<GetShoppingLists>(),
        getShoppingTotals: GetIt.instance<GetShoppingTotals>(),
      )..add(const LoadHistory()),
      child: const _HistoryView(),
    );
  }
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ShoppingListBloc, ShoppingListState>(
      listenWhen: (previous, current) {
        return previous.lists != current.lists &&
            current.status == ShoppingListStatus.success;
      },
      listener: (context, state) {
        context.read<HistoryBloc>().add(const LoadHistory());
      },
      child: Scaffold(
        appBar: const GrocifyAppBar(),
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
        body: SafeArea(
          child: BlocBuilder<HistoryBloc, HistoryState>(
            builder: (context, historyState) {
              return BlocBuilder<AppSettingsBloc, AppSettingsState>(
                builder: (context, settings) {
                  final entries = historyState.filteredEntries;
                  final total = _formatGrandTotal(
                    entries: entries,
                    settings: settings,
                  );

                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Shopping history',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1.1,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Revisit your completed trips and estimated grocery costs.',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                                fontSize: 11.sp,
                              ),
                        ),
                        SizedBox(height: 19.h),

                        // Summary cards
                        Row(
                          children: [
                            Expanded(
                              child: HistorySummaryCard(
                                icon: Icons.check_rounded,
                                title: 'Completed lists',
                                value:
                                    historyState.status == HistoryStatus.success
                                    ? '${historyState.completedListCount}'
                                    : '—',
                                iconBackground: AppColors.fresh,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: HistorySummaryCard(
                                icon: Icons.account_balance_wallet_outlined,
                                title: 'Estimated total',
                                value:
                                    historyState.status == HistoryStatus.success
                                    ? total
                                    : '—',
                                iconBackground: const Color(0xFFFFE5C2),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 22.h),

                        Text(
                          'Completed shopping lists',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                        SizedBox(height: 10.h),

                        // Date range filter
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 40.w,
                              child: Text(
                                'Date\nrange',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                      height: 1.2,
                                      fontSize: 10.sp,
                                    ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            SizedBox(
                              width: 128.w,
                              height: 36.h,
                              child: DropdownButtonFormField<HistoryDateRange>(
                                initialValue: historyState.dateRange,
                                isExpanded: true,
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 18.r,
                                ),
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 5.h,
                                  ),
                                  filled: true,
                                  fillColor: Theme.of(
                                    context,
                                  ).colorScheme.surface,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(11.r),
                                    borderSide: const BorderSide(
                                      color: AppColors.outline,
                                      width: 1.4,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(11.r),
                                    borderSide: const BorderSide(
                                      color: AppColors.outline,
                                      width: 1.4,
                                    ),
                                  ),
                                ),
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10.sp,
                                    ),
                                items: const [
                                  DropdownMenuItem(
                                    value: HistoryDateRange.allTime,
                                    child: Text('All time'),
                                  ),
                                  DropdownMenuItem(
                                    value: HistoryDateRange.last7Days,
                                    child: Text('Last 7 days'),
                                  ),
                                  DropdownMenuItem(
                                    value: HistoryDateRange.last30Days,
                                    child: Text('Last 30 days'),
                                  ),
                                  DropdownMenuItem(
                                    value: HistoryDateRange.thisYear,
                                    child: Text('This year'),
                                  ),
                                ],
                                onChanged: (range) {
                                  if (range != null) {
                                    context.read<HistoryBloc>().add(
                                      ChangeHistoryDateRange(range),
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),

                        // History list
                        if (historyState.status == HistoryStatus.loading ||
                            historyState.status == HistoryStatus.initial)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (historyState.status == HistoryStatus.failure)
                          _HistoryError(
                            message:
                                historyState.errorMessage ??
                                'Something went wrong.',
                            onRetry: () {
                              context.read<HistoryBloc>().add(
                                const LoadHistory(),
                              );
                            },
                          )
                        else if (entries.isEmpty)
                          const _HistoryEmptyState()
                        else
                          ...entries.map((entry) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: CompletedListCard(
                                entry: entry,
                                price: ShoppingEditorCurrency.formatPrice(
                                  amountMinor: entry.totals.estimatedTotalMinor,
                                  fromCurrency: entry.shoppingList.currencyCode,
                                  settings: settings,
                                ),
                                onTap: () {
                                  context.goNamed(
                                    'shopping-list-detail',
                                    pathParameters: {
                                      'listId': entry.shoppingList.id,
                                    },
                                    extra: entry.shoppingList,
                                  );
                                },
                              ),
                            );
                          }),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  String _formatGrandTotal({
    required List<HistoryListEntry> entries,
    required AppSettingsState settings,
  }) {
    if (entries.isEmpty) {
      return NumberFormat.currency(
        name: settings.selectedCurrency.code,
        symbol: settings.selectedCurrency.symbol,
        decimalDigits: settings.selectedCurrency.decimalDigits,
      ).format(0);
    }

    final target = settings.selectedCurrency;
    var total = 0.0;

    for (final entry in entries) {
      final source = AppCurrency.fromCode(entry.shoppingList.currencyCode);


      if (source.code != target.code) {
        final sourceRate = settings.exchangeRates[source.code];
        final targetRate = settings.exchangeRates[target.code];

        // Do not show a misleading combined amount if a conversion
        // rate is missing for one of the completed lists.
        if (sourceRate == null ||
            targetRate == null ||
            sourceRate <= 0 ||
            targetRate <= 0) {
          return '—';
        }
      }

      total += ShoppingEditorCurrency.convertAmount(
        amountMinor: entry.totals.estimatedTotalMinor,
        fromCurrency: source.code,
        settings: settings,
      );
    }

    return NumberFormat.currency(
      name: target.code,
      symbol: target.symbol,
      decimalDigits: target.decimalDigits,
    ).format(total);
  }
}

class _HistoryEmptyState extends StatelessWidget {
  const _HistoryEmptyState();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.outline, width: 1.5),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 34.r,
            color: colors.onSurfaceVariant,
          ),
          SizedBox(height: 9.h),
          Text(
            'No completed lists yet',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Your completed shopping trips will appear here.',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _HistoryError extends StatelessWidget {
  const _HistoryError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.red),
          SizedBox(height: 8.h),
          Text(message, textAlign: TextAlign.center),
          SizedBox(height: 10.h),
          FilledButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
