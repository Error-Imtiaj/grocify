
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

import 'package:grocify/app/router/app_router.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/theme/app_theme.dart';

import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_bloc.dart';
import 'package:grocify/features/dashboard/presentation/bloc/dashboard_overview_event.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';
import 'package:grocify/features/shopping_lists/presentation/bloc/new_list_bloc.dart';

class GrocifyApp extends StatelessWidget {
  const GrocifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final getIt = GetIt.instance;

    return MultiBlocProvider(
      providers: [
        // Global app settings BLoC.
        BlocProvider<AppSettingsBloc>.value(
          value: getIt<AppSettingsBloc>(),
        ),

        // Shopping list BLoC.
        BlocProvider<ShoppingListBloc>(
          create: (_) => getIt<ShoppingListBloc>(),
        ),

        // Shopping item BLoC.
        BlocProvider<ShoppingItemBloc>(
          create: (_) => getIt<ShoppingItemBloc>(),
        ),

        // New shopping list BLoC.
        BlocProvider<NewListBloc>(
          create: (_) => getIt<NewListBloc>(),
        ),

        // Dashboard overview BLoC.
        BlocProvider<DashboardOverviewBloc>(
          create: (_) => getIt<DashboardOverviewBloc>()
            ..add(const LoadDashboardOverview()),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<AppSettingsBloc, AppSettingsState>(
            builder: (context, settingsState) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: 'Grocify',
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: settingsState.themeMode,
                routerConfig: appRouter,
              );
            },
          );
        },
      ),
    );
  }
}
