
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/helper/decoration.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField(
      {super.key,
      required this.title,
      required this.controller,
      this.focusNode,
      this.icon,
      this.prefixIcon,
      this.prefixBoxConstraints,
      this.suffixBoxConstraints,
      this.fieldName,
      this.borderColor,
      this.onChanged,
      this.readOnly,
      this.onTap,
      this.keyboardType,
      this.inputFormatters, this.validator});

  final String title;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final Widget? icon;
  final Widget? prefixIcon;
  final BoxConstraints? prefixBoxConstraints;
  final BoxConstraints? suffixBoxConstraints;
  final String? fieldName;
  final Color? borderColor;
  final Function(String? val)? onChanged;
  final bool? readOnly;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String? val)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title).boldText(AppColors.color150A33, AppDimensions.d14.sp),
        AppSpacing.h10,
        TextFormField(
          textCapitalization: TextCapitalization.sentences,
          readOnly: readOnly ?? false,
          onTap: onTap,
          controller: controller,
          focusNode: focusNode,
          style: ViewDecoration.textStyle(AppDimensions.d14.sp, AppColors.color524B6B, FontWeight.w400),
          decoration: ViewDecoration.inputDecorationWithCurve("", AppColors.whiteColor,
              borderColor: borderColor ?? AppColors.transparentColor,
              icon: icon,
              prefixIcon: prefixIcon,
              contentPadding: EdgeInsets.symmetric(vertical: AppDimensions.d14.h, horizontal: AppDimensions.d20.w)),
          onChanged: onChanged,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          validator: validator,
        )
      ],
    );
  }
}
