import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:grocify/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:grocify/features/history/presentation/screens/history_screen.dart';
import 'package:grocify/features/navigation/presentations/widgets/grocify_bottom_navigation.dart';
import 'package:grocify/features/shopping_editor/presentation/screens/shopping_editor.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';
import 'package:grocify/features/shopping_lists/presentation/screens/new_list_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',

  routes: [
    StatefulShellRoute.indexedStack(
      builder:
          (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) {
            return Scaffold(
              body: navigationShell,

              // Persistent bottom navigation for all branches
              // and nested routes inside those branches.
              bottomNavigationBar: GrocifyBottomNavigation(
                navigationShell: navigationShell,
              ),
            );
          },

      branches: [
        // ==================================================
        // HOME BRANCH
        // ==================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',

              builder: (context, state) {
                return const DashboardScreen();
              },

              routes: [
                // Shopping Editor is nested under Home.
                GoRoute(
                  path: 'shopping-list/:listId',
                  name: 'shopping-list-detail',

                  builder: (context, state) {
                    final list = state.extra as ShoppingList;

                    return ShoppingEditor(key: ValueKey(list.id), list: list);
                  },
                ),
              ],
            ),
          ],
        ),

        // ==================================================
        // NEW LIST BRANCH
        // ==================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/new-list',
              name: 'new-list',

              builder: (context, state) {
                return const NewListScreen();
              },
            ),
          ],
        ),

        // ==================================================
        // HISTORY BRANCH
        // ==================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              name: 'history',

              builder: (context, state) {
                return const HistoryScreen();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
