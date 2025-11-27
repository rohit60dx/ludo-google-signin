// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:ludo_assignment/widgets/confirmation_bottomsheet.dart';
import 'package:ludo_assignment/widgets/custom_shape.dart';
import 'package:ludo_assignment/widgets/image_view.dart';
import 'package:ludo_assignment/widgets/upload_photo_bottomsheet.dart';


class CommonWidget {
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());

    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  /// common shimmer tile ~~~~~~~~~~~~~~~~~~~~~~~~~
  static Widget shimmerTile(double height,
      {double? width, double radius = 0.0}) {
    return Container(
      height: height,
      width: width ??
          MediaQuery.of(NavigationService.navigatorKey.currentContext!)
              .size
              .width,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(radius)),
    );
  }

  /// used in policies and permissions page
  static Widget appLogoAndPageNoRow(String pageNo) {
    return Padding(
        padding: EdgeInsets.only(
            left: AppDimensions.d26.w, right: AppDimensions.d24.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ImageView(
                path: AppImages.appLogo,
                width: AppDimensions.d34.w,
                height: AppDimensions.d34.h,
                fit: BoxFit.cover),
            Text("$pageNo ${"of".tr()} 2")
                .mediumText(AppColors.color616161, AppDimensions.d14.sp),
          ],
        ));
  }

  /// button with box decoration !!!!~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  static Widget commonButtonWithBoxDecoration(BuildContext context,
      {String? title, VoidCallback? onTap, bool active = true}) {
    return buttonTile(context, title: title, onTap: onTap, active: active);
  }

  static buttonTile(BuildContext context,
      {String? title, VoidCallback? onTap, bool active = true}) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: AppDimensions.d110.h,
        alignment: Alignment.bottomCenter,
        padding: EdgeInsets.only(
            bottom: AppDimensions.d36.h,
            top: AppDimensions.d16.h,
            left: AppDimensions.d24.w,
            right: AppDimensions.d24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppDimensions.d24.r),
            topRight: Radius.circular(AppDimensions.d24.r),
          ),
          border: Border.all(
              color: AppColors.colorF5F5F5, width: AppDimensions.d1.w),
        ),
        width: double.infinity,
        child: GestureDetector(
          onTap: onTap,
          child: CustomShape(
            child: Text(title.toString())
                .boldText(AppColors.whiteColor, AppDimensions.d16.sp),
            radius: BorderRadius.all(Radius.circular(AppDimensions.d100.r)),
            backgroundColor:
                AppColors.primaryColor.withOpacity(active ? 1.0 : 0.3),
            height: AppDimensions.d58.h,
          ),
        ),
      ),
    );
  }

  /// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  static BoxDecoration whiteBoxDecoration() {
    return BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(AppDimensions.d40.r)),
    );
  }

  /// divider!!!!
  static Widget divider(double height,
      {double? radius, Color? color, double? width}) {
    return Container(
        height: height,
        width: width,
        color: color ?? AppColors.borderGreyColor);
  }

  /// button with title and icon used in bottom sheet view~~~~~~~~~~~~~~~~
  static Widget buttonWithTitleAndIconInRow(
      String path, String optionText, VoidCallback? onTap,
      {Color? iconColor, Color? textColor}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.transparentColor,
        height: AppDimensions.d58.h,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
        child: Row(
          children: [
            ImageView(
                path: path,
                height: AppDimensions.d20.h,
                width: AppDimensions.d20.w,
                color: iconColor ?? AppColors.blackColor),
            SizedBox(width: AppDimensions.d16.w),
            Expanded(
              child: Text(optionText.tr()).boldText(
                  textColor ?? AppColors.blackColor, AppDimensions.d16,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            )
          ],
        ),
      ),
    );
  }

// ─────────────────────────────────────────────────────────────────────────────
//  common_widget.dart  →  uploadPhotoBottomSheet
// ─────────────────────────────────────────────────────────────────────────────
  static Future<void> uploadPhotoBottomSheet(
    BuildContext context, {
    double? height,
    final VoidCallback? cameraOnTap,
    final VoidCallback? galleryOnTap,
    final bool? recordVideo,
    final VoidCallback? recordVideoOnTap,
  }) async {
    // Show the UI first – the callbacks will handle permissions later.
    await showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.d40.r),
        ),
      ),
      backgroundColor: Colors.white,
      barrierColor: AppColors.color09101D.withOpacity(0.7),
      context: context,
      builder: (_) => UploadPhotoBottomSheet(
        height: height ?? AppDimensions.d303.h,
        cameraOnTap: cameraOnTap,
        galleryOnTap: galleryOnTap,
        recordVideo: recordVideo,
        recordVideoOnTap: recordVideoOnTap,
      ),
    );
  }

  static Widget saveBtn(String title,
      {VoidCallback? onTap, Color? bgColor, double? width}) {
    return CustomShape(
        onTap: onTap,
        height: AppDimensions.d50.h,
        width: width ?? AppDimensions.d213.w,
        child: Text(title.tr().toUpperCase())
            .boldText(AppColors.whiteColor, AppDimensions.d16.sp),
        radius: BorderRadius.circular(AppDimensions.d6.r),
        backgroundColor: bgColor ?? AppColors.primaryColor);
  }

  static confirmationBottomSheet(
      BuildContext context, String title, String desc,
      {String? positiveBtnTitle,
      String? negativeBtnTitle,
      VoidCallback? onPositiveBtnTap,
      VoidCallback? onNegativeBtnTap}) {
    return showModalBottomSheet(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.d40.r),
        )),
        backgroundColor: Colors.white,
        barrierColor: AppColors.color09101D.withOpacity(0.7),
        context: context,
        builder: (BuildContext context) {
          return ConfirmationBottomSheet(
              title: title,
              desc: desc,
              positiveBtnTitle: positiveBtnTitle,
              negativeBtnTitle: negativeBtnTitle,
              onPositiveBtnTap: onPositiveBtnTap,
              onNegativeBtnTap: onNegativeBtnTap);
        });
  }

  static Widget selectGenderContainer(
      String title, VoidCallback onTap, bool checked,
      {Color? color}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: AppDimensions.d45.h,
          decoration: BoxDecoration(
              color: color ?? AppColors.whiteColor,
              borderRadius:
                  BorderRadius.all(Radius.circular(AppDimensions.d10.r))),
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.d20.w),
          child: Row(
            children: [
              checked
                  ? const Icon(Icons.radio_button_checked,
                      color: AppColors.colorFF9228)
                  : const Icon(Icons.radio_button_off,
                      color: AppColors.color524B6B),
              AppSpacing.w10,
              Text(title)
                  .mediumText(AppColors.color524B6B, AppDimensions.d14.sp),
            ],
          ),
        ),
      ),
    );
  }


}