
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';

class CustomCircularBar extends StatelessWidget {
  final Color? bgColor;

  const CustomCircularBar({super.key, this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      color: bgColor ?? Colors.black.withOpacity(0.6),
      child: Center(
        child: SizedBox(
          width: AppDimensions.d34.w,
          height: AppDimensions.d34.w,
          child: const CircularProgressIndicator(
            strokeWidth: 3,
            backgroundColor: AppColors.greyScale,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppColors.loaderBlackColor,
            ),
          ),
        ),
      ),
    );
  }
}