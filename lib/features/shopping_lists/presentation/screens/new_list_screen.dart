
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/di/injection_container.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/widgets/grocify_app_bar.dart';

import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_event.dart';

import 'package:grocify/features/shopping_lists/presentation/bloc/new_list_bloc.dart';
import 'package:grocify/features/shopping_lists/presentation/bloc/new_list_event.dart';
import 'package:grocify/features/shopping_lists/presentation/bloc/new_list_state.dart';

import 'package:grocify/features/shopping_lists/presentation/widgets/product_form_card.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/product_list_card.dart';
import 'package:grocify/features/shopping_lists/presentation/widgets/shopping_list_summary_card.dart';

import 'package:grocify/features/shopping_lists/presentation/dialogs/edit_product_sheet.dart';
import 'package:grocify/features/shopping_lists/presentation/dialogs/delete_product_dialog.dart';

class NewListScreen extends StatefulWidget {
  const NewListScreen({super.key});

  @override
  State<NewListScreen> createState() => _NewListScreenState();
}

class _NewListScreenState extends State<NewListScreen> {
  final TextEditingController _listNameController =
      TextEditingController();

  @override
  void dispose() {
    _listNameController.dispose();
    super.dispose();
  }

  Future<void> _editProduct(
    BuildContext context,
    int index,
    DraftProduct product,
    String currencyCode,
  ) async {
    // Capture the BLoC before opening the modal.
    final newListBloc = context.read<NewListBloc>();

    // Remove focus from the previous text field.
    FocusManager.instance.primaryFocus?.unfocus();

    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      isScrollControlled: true,
      requestFocus: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      barrierColor: Colors.black54,
      builder: (_) {
        return EditProductSheet(
          bloc: newListBloc,
          index: index,
          name: product.name,
          quantity: product.quantity,
          unit: product.unit,
          category: product.category,
          unitPrice: product.unitPrice,
          currencyCode: currencyCode,
        );
      },
    );

    // Keep the keyboard closed after the modal is dismissed.
    if (mounted) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  void _deleteProduct(
    BuildContext context,
    int index,
    String productName,
  ) {
    DeleteProductDialog.show(
      context,
      productName: productName,
      onConfirm: () {
        context.read<NewListBloc>().add(
          NewListEvent.deleteProduct(index: index),
        );
      },
    );
  }

  String _formatPrice(
    double amount,
    String symbol,
    int decimalDigits,
  ) {
    return '$symbol${amount.toStringAsFixed(decimalDigits)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NewListBloc>(
      create: (_) => getIt<NewListBloc>(),
      child: BlocListener<NewListBloc, NewListState>(
        listenWhen: (previous, current) =>
            previous.saveStatus != current.saveStatus,
        listener: (context, state) {
          if (state.saveStatus == NewListSaveStatus.success) {
            _listNameController.clear();

            // Immediately refresh the dashboard after saving.
            context
                .read<DashboardOverviewBloc>()
                .add(const RefreshDashboardOverview());

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.successMessage ?? 'Shopping list saved.',
                ),
              ),
            );

            // Clear the New List draft after successful saving.
            context.read<NewListBloc>().add(
              const NewListEvent.reset(),
            );
          }

          if (state.saveStatus == NewListSaveStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage ?? 'Could not save shopping list.',
                ),
              ),
            );
          }
        },
        child: BlocBuilder<AppSettingsBloc, AppSettingsState>(
          builder: (context, settingsState) {
            final currency = settingsState.selectedCurrency;

            return Scaffold(
              appBar: const GrocifyAppBar(),
              body: SafeArea(
                top: false,
                child: BlocBuilder<NewListBloc, NewListState>(
                  builder: (context, state) {
                    final productTileData = state.products.map(
                      (product) {
                        return ProductListTileData(
                          name: product.name,
                          quantity: product.quantity,
                          unit: product.unit,
                          category: product.category,
                          price: _formatPrice(
                            product.totalPrice,
                            currency.symbol,
                            currency.decimalDigits,
                          ),
                          unitPrice: _formatPrice(
                            product.unitPrice,
                            currency.symbol,
                            currency.decimalDigits,
                          ),
                        );
                      },
                    ).toList();

                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        20.w,
                        14.h,
                        20.w,
                        28.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Create your shopping list',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontSize: 23.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),

                          SizedBox(height: 5.h),

                          Text(
                            'Give your trip a name, then add what you need.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 12.sp,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),

                          SizedBox(height: 17.h),

                          ProductFormCard(
                            currencyCode: currency.code,
                            listNameController: _listNameController,
                          ),

                          SizedBox(height: 16.h),

                          ProductListCard(
                            products: productTileData,
                            estimatedTotal: _formatPrice(
                              state.estimatedTotal,
                              currency.symbol,
                              currency.decimalDigits,
                            ),
                            onEditProduct: (index) {
                              if (index < 0 ||
                                  index >= state.products.length) {
                                return;
                              }

                              _editProduct(
                                context,
                                index,
                                state.products[index],
                                currency.code,
                              );
                            },
                            onDeleteProduct: (index) {
                              if (index < 0 ||
                                  index >= state.products.length) {
                                return;
                              }

                              _deleteProduct(
                                context,
                                index,
                                state.products[index].name,
                              );
                            },
                            onSave: () {
                              context.read<NewListBloc>().add(
                                NewListEvent.saveList(
                                  currencyCode: currency.code,
                                  decimalDigits: currency.decimalDigits,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 16.h),

                          ShoppingListSummaryCard(
                            productCount: state.productCount,
                            estimatedTotal: _formatPrice(
                              state.estimatedTotal,
                              currency.symbol,
                              currency.decimalDigits,
                            ),
                            currencyCode: currency.code,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
