import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/helper/common_widget.dart';
import 'package:ludo_assignment/widgets/custom_shape.dart';

class UploadPhotoBottomSheet extends StatelessWidget {
  const UploadPhotoBottomSheet(
      {super.key, this.height, this.cameraOnTap, this.galleryOnTap, this.recordVideo, this.recordVideoOnTap});

  final double? height;
  final VoidCallback? cameraOnTap;
  final VoidCallback? galleryOnTap;
  final bool? recordVideo;
  final VoidCallback? recordVideoOnTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: CommonWidget.whiteBoxDecoration(),
      height: height,
      padding: EdgeInsets.symmetric(vertical: AppDimensions.d16.h, horizontal: AppDimensions.d24.w),
      child: Column(
        children: [
          CommonWidget.divider(AppDimensions.d3.h, color: AppColors.colorE0E0E0, width: AppDimensions.d38.w),
          Expanded(
            child: GestureDetector(
              onVerticalDragStart: (_) {},
              child: Container(
                color: AppColors.transparentColor,
                child: Column(
                  children: [
                    SizedBox(height: AppDimensions.d24.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("upload_a_new_photo".tr()).boldText(AppColors.blackColor, AppDimensions.d16.sp),
                    ),
                    SizedBox(height: AppDimensions.d16.h),
                    uploadPhotoOptionsView()
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget uploadPhotoOptionsView() {
    return CustomShape(
        //height: DimensionConstants.d178.h,
        radius: BorderRadius.all(Radius.circular(AppDimensions.d8.r)),
        backgroundColor: AppColors.colorF5F5F5,
        child: Column(
          children: [
            CommonWidget.buttonWithTitleAndIconInRow(AppImages.icPhotoLibrary, "view_photo_library", galleryOnTap),
            CommonWidget.divider(AppDimensions.d1.h, color: AppColors.colorE0E0E0),
            CommonWidget.buttonWithTitleAndIconInRow(AppImages.icCamera, "take_a_photo", cameraOnTap),
            if (recordVideoOnTap != null) ...{
              CommonWidget.divider(AppDimensions.d1.h, color: AppColors.colorE0E0E0),
              CommonWidget.buttonWithTitleAndIconInRow(AppImages.icRecordVideo, "record_a_video", recordVideoOnTap)
            }
          ],
        ));
  }
}
