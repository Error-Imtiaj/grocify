import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:grocify/core/theme/app_colors.dart';

class GrocifyBottomNavigation extends StatelessWidget {
  const GrocifyBottomNavigation({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    _NavigationDestinationData(label: 'Home', icon: Icons.grid_view_rounded),
    _NavigationDestinationData(label: 'New list', icon: Icons.add_rounded),
    _NavigationDestinationData(label: 'History', icon: Icons.history_rounded),
  ];

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final borderColor = isDark ? AppColors.darkOutline : AppColors.outline;

    final inactiveIconColor = isDark ? AppColors.darkInk : AppColors.ink;

    return Material(
      color: theme.colorScheme.surface,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: borderColor, width: 1.5.w),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 62.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
              child: Row(
                children: List.generate(_destinations.length, (index) {
                  final destination = _destinations[index];
                  final isSelected = navigationShell.currentIndex == index;

                  return Expanded(
                    child: InkWell(
                      onTap: () => _onDestinationSelected(index),
                      borderRadius: BorderRadius.circular(12.r),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            curve: Curves.easeOut,
                            width: 46.w,
                            height: 30.h,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.lime
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: borderColor,
                                width: 1.5.w,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: borderColor,
                                        offset: Offset(2.w, 2.h),
                                        blurRadius: 0,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Icon(
                              destination.icon,
                              size: 17.sp,
                              color: isSelected
                                  ? AppColors.onLime
                                  : inactiveIconColor,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            destination.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationDestinationData {
  const _NavigationDestinationData({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
