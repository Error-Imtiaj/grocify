
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:grocify/core/theme/app_colors.dart';

import 'package:grocify/features/shopping_editor/presentation/widgets/editor_bottom_sheet.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_event.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditorDeleteSheet {
  const ShoppingEditorDeleteSheet._();

  static Future<void> show(
    BuildContext context, {
    required ShoppingList list,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return EditorBottomSheet(
          title: 'Delete shopping list?',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '“${list.name}” will be permanently removed.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.mutedInk,
                    ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 38.h,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.ink,
                          side: BorderSide(
                            color: AppColors.outline,
                            width: 1.w,
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: SizedBox(
                      height: 38.h,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.red.shade700,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          context.read<ShoppingListBloc>().add(
                            ShoppingListEvent.delete(id: list.id),
                          );

                          Navigator.of(sheetContext).pop();
                          context.goNamed('home');
                        },
                        child: const Text('Delete'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
