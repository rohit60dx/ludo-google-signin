import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/widgets/custom_shape.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class CommonImageDialog {
  static Future<void> showImageDialogWithSingleButton(
      {required BuildContext context,
      required String title,
      Color? titleColor,
      required String description,
      required String buttonText,
      required VoidCallback onTap,
      Color? primaryButtonBgColor,
      Color? secondaryButtonBgColor,
      bool dismissible = true,
      required String imagePath,
      required Color? buttonColor}) {
    return showDialog(
      context: context,
      barrierDismissible: dismissible,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        backgroundColor: Colors.white,
        child: Container(
       
          padding: EdgeInsets.all(AppDimensions.d24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(Icons.close, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 8),

              // Title
              Text(
                title.tr(),
                textAlign: TextAlign.center,
              ).mediumText(
                titleColor ?? Colors.black87,
                AppDimensions.d24,
                fontWeight: FontWeight.w500,
              ),
              AppSpacing.h53,

              ImageView(
                width: AppDimensions.d162.w,
                path: imagePath,
                fit: BoxFit.cover,
              ),
             AppSpacing.h53,
              // Description
              Text(
                description.tr(),
              ).semiBoldText(
                Colors.black54,
                AppDimensions.d16,
                align: TextAlign.center,
              ),
              AppSpacing.h40,

              // Action Buttons
              CustomShape(
                height: AppDimensions.d60.h,
                onTap: onTap,
                child: Text(buttonText).boldText(
                  AppColors.whiteColor,
                  AppDimensions.d16,
                  fontWeight: FontWeight.w900,
                ),
                radius: BorderRadius.all(
                  Radius.circular(AppDimensions.d12.r),
                ),
                backgroundColor: buttonColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
