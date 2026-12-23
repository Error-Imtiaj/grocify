import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/core/settings/app_currency.dart';
import 'package:grocify/core/settings/bloc/app_setting_bloc.dart';
import 'package:grocify/core/settings/bloc/app_setting_event.dart';
import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/core/theme/app_colors.dart';

class GrocifyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GrocifyAppBar({super.key, this.title = 'Grocify.'});

  final String title;

  @override
  Size get preferredSize => Size.fromHeight(100.h);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsBloc, AppSettingsState>(
      builder: (context, state) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;

        final borderColor = isDark ? AppColors.darkOutline : AppColors.outline;

        return Material(
          color: theme.colorScheme.surface,
          child: Container(
            height: preferredSize.height,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: borderColor, width: 1.5.w),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  // Brand logo
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      // border: Border.all(
                      //   color: Theme.of(context).colorScheme.outline,
                      //   width: 3.5.w,
                      // ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/logo/app-logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 8.w),

                  // Brand name
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.7,
                      ),
                    ),
                  ),

                  // Currency selector
                  PopupMenuButton<String>(
                    tooltip: 'Change currency',
                    initialValue: state.currencyCode,
                    onSelected: (code) {
                      context.read<AppSettingsBloc>().add(
                        CurrencyChanged(code),
                      );
                    },
                    color: theme.colorScheme.surface,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(color: borderColor, width: 1.5.w),
                    ),
                    itemBuilder: (context) {
                      return AppCurrency.supportedCurrencies.map((currency) {
                        final isSelected = currency.code == state.currencyCode;

                        return PopupMenuItem<String>(
                          value: currency.code,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 42.w,
                                child: Text(
                                  currency.code,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  currency.name,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_rounded,
                                  size: 18.sp,
                                  color: theme.colorScheme.primary,
                                ),
                            ],
                          ),
                        );
                      }).toList();
                    },
                    child: Container(
                      height: 36.h,
                      padding: EdgeInsets.symmetric(horizontal: 9.w),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(11.r),
                        border: Border.all(color: borderColor, width: 1.3.w),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.currency_exchange_rounded,
                            size: 16.sp,
                            color: theme.colorScheme.onSurface,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            state.currencyCode,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 8.w),

                  // Theme selector
                  InkWell(
                    onTap: () {
                      context.read<AppSettingsBloc>().add(const ThemeToggled());
                    },
                    borderRadius: BorderRadius.circular(11.r),
                    child: Container(
                      width: 36.w,
                      height: 36.w,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(11.r),
                        border: Border.all(color: borderColor, width: 1.3.w),
                      ),
                      child: Icon(
                        isDark
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        size: 18.sp,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
