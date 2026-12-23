import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/features/shopping_editor/presentation/widgets/editor_bottom_sheet.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_item/shopping_item_event.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';

class ShoppingEditorDeleteItemSheet {
  const ShoppingEditorDeleteItemSheet._();

  static Future<void> show(
    BuildContext context, {
    required ShoppingItem item,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,

      builder: (sheetContext) {
        return EditorBottomSheet(
          title: 'Delete product?',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Remove “${item.name}” from this list?',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 18.h),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 38.h,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                        },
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
                          context.read<ShoppingItemBloc>().add(
                            ShoppingItemEvent.delete(itemId: item.id),
                          );

                          Navigator.of(sheetContext).pop();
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
