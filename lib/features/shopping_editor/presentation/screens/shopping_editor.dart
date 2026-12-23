import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/theme/app_colors.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_event.dart';

import 'package:grocify/features/shopping_editor/presentation/dialogs/shopping_editor_delete_product_sheet.dart';
import 'package:grocify/features/shopping_editor/presentation/dialogs/shopping_editor_delete_sheet.dart';
import 'package:grocify/features/shopping_editor/presentation/dialogs/shopping_editor_product_sheet.dart';
import 'package:grocify/features/shopping_editor/presentation/dialogs/shopping_editor_rename_sheet.dart';

import 'package:grocify/features/shopping_editor/presentation/utils/shopping_editor_currency.dart';
import 'package:grocify/features/shopping_editor/presentation/utils/shopping_editor_pdf.dart';

import 'package:grocify/features/shopping_editor/presentation/widgets/shopping_editor_actions.dart';
import 'package:grocify/features/shopping_editor/presentation/widgets/shopping_editor_header.dart';
import 'package:grocify/features/shopping_editor/presentation/widgets/shopping_editor_items_section.dart';
import 'package:grocify/features/shopping_editor/presentation/widgets/shopping_editor_summary.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_event.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_state.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_state.dart';

import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditor extends StatefulWidget {
  const ShoppingEditor({super.key, required this.list});

  final ShoppingList list;

  @override
  State<ShoppingEditor> createState() => _ShoppingEditorState();
}

class _ShoppingEditorState extends State<ShoppingEditor> {
  @override
  void initState() {
    super.initState();

    context.read<ShoppingItemBloc>().add(
      ShoppingItemEvent.load(listId: widget.list.id),
    );
  }

  ShoppingList _getCurrentList(ShoppingListState state) {
    for (final list in state.lists) {
      if (list.id == widget.list.id) {
        return list;
      }
    }

    return widget.list;
  }

  int _calculateTotal(List<ShoppingItem> items) {
    return items.fold<int>(
      0,
      (sum, item) => sum + (item.estimatedPriceMinor * item.quantity).round(),
    );
  }

  void _toggleItem(ShoppingItem item) {
    context.read<ShoppingItemBloc>().add(
      ShoppingItemEvent.togglePurchased(
        itemId: item.id,
        isPurchased: !item.isPurchased,
      ),
    );
  }

  void _downloadPdf({
    required ShoppingList list,
    required ShoppingItemState state,
    required AppSettingsState settings,
  }) {
    ShoppingEditorPdf.download(
      list: list,
      items: state.items,
      settings: settings,
    );
  }

  void _addProduct({required ShoppingList list}) {
    ShoppingEditorProductSheet.show(context, list: list);
  }

  void _editProduct({required ShoppingList list, required ShoppingItem item}) {
    ShoppingEditorProductSheet.show(context, list: list, item: item);
  }

  void _renameList(ShoppingList list) {
    ShoppingEditorRenameSheet.show(context, list: list);
  }

  void _deleteList(ShoppingList list) {
    ShoppingEditorDeleteSheet.show(context, list: list);
  }

  void _deleteProduct(ShoppingItem item) {
    ShoppingEditorDeleteItemSheet.show(context, item: item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: const GrocifyAppBar(),
      body: MultiBlocListener(
        listeners: [
          // Refresh dashboard after product changes.
          BlocListener<ShoppingItemBloc, ShoppingItemState>(
            listenWhen: (previous, current) {
              return current.status == ShoppingItemStatus.success &&
                  previous.items != current.items;
            },
            listener: (context, state) {
              context.read<DashboardOverviewBloc>().add(
                const RefreshDashboardOverview(),
              );
            },
          ),

          // Refresh dashboard after shopping-list changes.
          BlocListener<ShoppingListBloc, ShoppingListState>(
            listenWhen: (previous, current) {
              return current.lists != previous.lists;
            },
            listener: (context, state) {
              context.read<DashboardOverviewBloc>().add(
                const RefreshDashboardOverview(),
              );
            },
          ),
        ],
        child: SafeArea(
          top: false,
          child: BlocBuilder<ShoppingListBloc, ShoppingListState>(
            builder: (context, listState) {
              final list = _getCurrentList(listState);

              return BlocBuilder<AppSettingsBloc, AppSettingsState>(
                builder: (context, settings) {
                  return BlocConsumer<ShoppingItemBloc, ShoppingItemState>(
                    listener: (context, state) {
                      if (state.status == ShoppingItemStatus.failure &&
                          state.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.errorMessage!)),
                        );
                      }
                    },
                    builder: (context, state) {
                     

                      final purchased = state.items
                          .where((item) => item.isPurchased)
                          .toList();

                      final total = _calculateTotal(state.items);

                      final totalText = ShoppingEditorCurrency.formatPrice(
                        amountMinor: total,
                        fromCurrency: list.currencyCode,
                        settings: settings,
                      );

                      return SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 24.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section 1: Header
                            ShoppingEditorHeader(shoppingList: list),

                            // Section 2: Estimated total and progress
                            ShoppingEditorSummary(
                              estimatedTotalText: totalText,
                              checkedItemCount: purchased.length,
                              totalItemCount: state.items.length,
                              onDownloadPdf: () {
                                if (state.status ==
                                    ShoppingItemStatus.success) {
                                  _downloadPdf(
                                    list: list,
                                    state: state,
                                    settings: settings,
                                  );
                                }
                              },
                            ),

                            // Section 3: List actions
                            ShoppingEditorActions(
                              onAddProduct: () {
                                _addProduct(list: list);
                              },
                              onRenameList: () {
                                _renameList(list);
                              },
                              onDeleteList: () {
                                _deleteList(list);
                              },
                            ),

                            // Section 4: Remaining and purchased products
                            if (state.status == ShoppingItemStatus.loading ||
                                state.status == ShoppingItemStatus.initial)
                              Padding(
                                padding: EdgeInsets.all(35.r),
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else if (state.status == ShoppingItemStatus.failure)
                              Padding(
                                padding: EdgeInsets.all(24.r),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        state.errorMessage ??
                                            'Could not load products.',
                                        textAlign: TextAlign.center,
                                      ),
                                      SizedBox(height: 12.h),
                                      OutlinedButton.icon(
                                        onPressed: () {
                                          context.read<ShoppingItemBloc>().add(
                                            ShoppingItemEvent.load(
                                              listId: list.id,
                                            ),
                                          );
                                        },
                                        icon: const Icon(Icons.refresh),
                                        label: const Text('Try again'),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              ShoppingEditorItemsSection(
                                shoppingList: list,
                                items: state.items,
                                onToggle: _toggleItem,
                                onEdit: (item) {
                                  _editProduct(list: list, item: item);
                                },
                                onDelete: _deleteProduct,
                                priceFormatter:
                                    ({
                                      required item,
                                      required shoppingList,
                                      required settings,
                                      required perUnit,
                                    }) {
                                      return ShoppingEditorCurrency.formatItemPrice(
                                        unitPriceMinor:
                                            item.estimatedPriceMinor,
                                        quantity: item.quantity,
                                        fromCurrency: shoppingList.currencyCode,
                                        settings: settings,
                                        perUnit: perUnit,
                                      );
                                    },
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
