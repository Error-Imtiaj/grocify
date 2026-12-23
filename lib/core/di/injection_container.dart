import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:grocify/core/currency/currency_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:grocify/core/database/app_database.dart';
import 'package:grocify/core/database/dao/shopping_item_dao.dart';
import 'package:grocify/core/database/dao/shopping_list_dao.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';

import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';

import 'package:grocify/features/shopping_lists/data/repositories/shopping_item_repo_impl.dart';
import 'package:grocify/features/shopping_lists/data/repositories/shopping_list_repo_impl.dart';

import 'package:grocify/features/shopping_lists/domain/repositories/shopping_item_repo.dart';
import 'package:grocify/features/shopping_lists/domain/repositories/shopping_list_repo.dart';

import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/add_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/delete_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_items.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/get_shopping_totals.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/toggle_shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_items/update_shopping_item.dart';

import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/create_shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/delete_shopping_list.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_list_by_id.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/get_shopping_lists.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/search_shopping_lists.dart';
import 'package:grocify/features/shopping_lists/domain/usecases/shopping_lists/update_shopping_list.dart';

import 'package:grocify/features/shopping_lists/presentation/bloc/new_list_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Shared preferences.
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // HTTP client.
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
  );

  // Currency exchange service.
  getIt.registerLazySingleton<CurrencyExchangeService>(
    () => CurrencyExchangeService(
      dio: getIt<Dio>(),
      preferences: getIt<SharedPreferences>(),
    ),
  );

  // Database.
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // App settings BLoC.
  getIt.registerLazySingleton<AppSettingsBloc>(
    () => AppSettingsBloc(
      preferences: getIt<SharedPreferences>(),
      currencyExchangeService: getIt<CurrencyExchangeService>(),
    ),
  );

  // DAOs.
  getIt.registerLazySingleton<ShoppingListDao>(
    () => ShoppingListDao(getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<ShoppingItemDao>(
    () => ShoppingItemDao(getIt<AppDatabase>()),
  );

  // Repositories.
  getIt.registerLazySingleton<ShoppingListRepository>(
    () => ShoppingListRepositoryImpl(getIt<ShoppingListDao>()),
  );

  getIt.registerLazySingleton<ShoppingItemRepository>(
    () => ShoppingItemRepositoryImpl(getIt<ShoppingItemDao>()),
  );

  // Shopping list use cases.
  getIt.registerLazySingleton(
    () => CreateShoppingList(getIt<ShoppingListRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetShoppingLists(getIt<ShoppingListRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetShoppingListById(getIt<ShoppingListRepository>()),
  );

  getIt.registerLazySingleton(
    () => UpdateShoppingList(getIt<ShoppingListRepository>()),
  );

  getIt.registerLazySingleton(
    () => DeleteShoppingList(getIt<ShoppingListRepository>()),
  );

  getIt.registerLazySingleton(
    () => SearchShoppingLists(getIt<ShoppingListRepository>()),
  );

  // Shopping item use cases.
  getIt.registerLazySingleton(
    () => AddShoppingItem(getIt<ShoppingItemRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetShoppingItems(getIt<ShoppingItemRepository>()),
  );

  getIt.registerLazySingleton(
    () => UpdateShoppingItem(getIt<ShoppingItemRepository>()),
  );

  getIt.registerLazySingleton(
    () => DeleteShoppingItem(getIt<ShoppingItemRepository>()),
  );

  getIt.registerLazySingleton(
    () => ToggleShoppingItem(getIt<ShoppingItemRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetShoppingTotals(getIt<ShoppingItemRepository>()),
  );

  // Shopping List BLoC.
  getIt.registerFactory<ShoppingListBloc>(
    () => ShoppingListBloc(
      createShoppingList: getIt<CreateShoppingList>(),
      getShoppingLists: getIt<GetShoppingLists>(),
      updateShoppingList: getIt<UpdateShoppingList>(),
      deleteShoppingList: getIt<DeleteShoppingList>(),
      searchShoppingLists: getIt<SearchShoppingLists>(),
    ),
  );

  // Shopping Item BLoC.
  getIt.registerFactory<ShoppingItemBloc>(
    () => ShoppingItemBloc(
      addShoppingItem: getIt<AddShoppingItem>(),
      getShoppingItems: getIt<GetShoppingItems>(),
      updateShoppingItem: getIt<UpdateShoppingItem>(),
      deleteShoppingItem: getIt<DeleteShoppingItem>(),
      toggleShoppingItem: getIt<ToggleShoppingItem>(),
      getShoppingTotals: getIt<GetShoppingTotals>(),
    ),
  );

  // New List BLoC.
  getIt.registerFactory<NewListBloc>(
    () => NewListBloc(
      createShoppingList: getIt<CreateShoppingList>(),
      addShoppingItem: getIt<AddShoppingItem>(),
    ),
  );

  // Dashboard overview BLoC.
  getIt.registerFactory<DashboardOverviewBloc>(
  () => DashboardOverviewBloc(
    getShoppingLists: getIt<GetShoppingLists>(),
    getShoppingTotals: getIt<GetShoppingTotals>(),
    appSettingsBloc: getIt<AppSettingsBloc>(),
  ),
);
}
