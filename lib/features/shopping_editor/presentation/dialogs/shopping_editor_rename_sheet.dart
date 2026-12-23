
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:grocify/features/shopping_editor/presentation/widgets/editor_bottom_sheet.dart';

import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_bloc.dart';
import 'package:grocify/features/shopping_lists/bloc/shopping_list/shopping_list_event.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditorRenameSheet {
  const ShoppingEditorRenameSheet._();

  static Future<void> show(
    BuildContext context, {
    required ShoppingList list,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RenameListSheet(list: list),
    );
  }
}

class _RenameListSheet extends StatefulWidget {
  const _RenameListSheet({
    required this.list,
  });

  final ShoppingList list;

  @override
  State<_RenameListSheet> createState() => _RenameListSheetState();
}

class _RenameListSheetState extends State<_RenameListSheet> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.list.name,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a list name.'),
        ),
      );
      return;
    }

    context.read<ShoppingListBloc>().add(
      ShoppingListEvent.update(
        list: widget.list.copyWith(
          name: name,
          updatedAt: DateTime.now(),
        ),
      ),
    );

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Shopping list renamed.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: EditorBottomSheet(
        title: 'Rename list',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EditorFieldLabel('List name'),
            EditorTextField(
              controller: _nameController,
              hintText: 'Shopping list name',
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
            ),
            SizedBox(height: 16.h),
            EditorPrimaryButton(
              label: 'Save name',
              icon: Icons.check,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
