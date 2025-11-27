import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:ludo_assignment/widgets/custom_shape.dart' show CustomShape;

class ConfirmationBottomSheet extends StatelessWidget {
  const ConfirmationBottomSheet(
      {super.key,
      required this.title,
      required this.desc,
      this.positiveBtnTitle,
      this.negativeBtnTitle,
      this.onPositiveBtnTap,
      this.onNegativeBtnTap});

  final String title;
  final String desc;
  final String? positiveBtnTitle;
  final String? negativeBtnTitle;
  final VoidCallback? onPositiveBtnTap;
  final VoidCallback? onNegativeBtnTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppDimensions.d308.h,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.d6.r)),
      ),
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.d30.w),
      child: Column(
        children: [
          AppSpacing.h25,
          Container(
            height: AppDimensions.d4.h,
            width: AppDimensions.d30.w,
            decoration:
                BoxDecoration(color: AppColors.color130160, borderRadius: BorderRadius.circular(AppDimensions.d6.r)),
          ),
          AppSpacing.h40,
          Text(title).boldText(AppColors.color150B3D, AppDimensions.d16.sp),
          AppSpacing.h10,
          Text(desc).regularText(AppColors.color524B6B, AppDimensions.d14.sp, align: TextAlign.center),
          AppSpacing.h40,
          CustomShape(
              onTap: onPositiveBtnTap,
              height: AppDimensions.d50.h,
              child: Text(positiveBtnTitle ?? "yes".tr().toUpperCase())
                  .boldText(AppColors.whiteColor, AppDimensions.d14.sp),
              radius: BorderRadius.circular(AppDimensions.d6.r),
              backgroundColor: AppColors.primaryColor),
          AppSpacing.h10,
          CustomShape(
              onTap: onNegativeBtnTap ??
                  () {
                    NavigationService.goBack();
                  },
              height: AppDimensions.d50.h,
              child: Text(negativeBtnTitle ?? "cancel".tr().toUpperCase())
                  .boldText(AppColors.whiteColor, AppDimensions.d14.sp),
              radius: BorderRadius.circular(AppDimensions.d6.r),
              backgroundColor: AppColors.colorD6CDFE),
        ],
      ),
    );
  }
}
