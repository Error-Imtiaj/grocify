
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListNameField extends StatelessWidget {
  const ListNameField({
    super.key,
    required this.controller,
    this.focusNode,
    this.onChanged,
    this.hintText = 'e.g. Weekly groceries',
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'List name',
          style: theme.textTheme.labelMedium?.copyWith(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: colors.onSurface,
          ),
        ),
        SizedBox(height: 6.h),
        SizedBox(
          height: 42.h,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                fontSize: 11.sp,
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: colors.surface,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 11.w,
                vertical: 9.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: colors.outline,
                  width: 1.w,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: colors.primary,
                  width: 1.5.w,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: colors.error,
                  width: 1.w,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: colors.error,
                  width: 1.5.w,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
