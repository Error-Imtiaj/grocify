
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocify/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:grocify/features/history/presentation/screens/history_screen.dart';

import 'package:grocify/features/navigation/presentations/widgets/grocify_bottom_navigation.dart';
import 'package:grocify/features/shopping_lists/presentation/screens/new_list_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: GrocifyBottomNavigation(
            navigationShell: navigationShell,
          ),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/new-list',
              name: 'new-list',
              builder: (context, state) => const NewListScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              name: 'history',
              builder: (context, state) => const HistoryScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
