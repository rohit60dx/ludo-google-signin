import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';


class CommonDialog {
  static Future<void> show({
    required BuildContext context,
    required String title,
    Color? titleColor,
    required String description,
    required String primaryButtonText,
    String? secondaryButtonText,
    required VoidCallback onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    Color? primaryButtonBgColor,
    Color? secondaryButtonBgColor,
    bool dismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: dismissible,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              dismissible
                  ? Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: const Icon(Icons.close, color: Colors.black54),
                      ),
                    )
                  : SizedBox.shrink(),
              const SizedBox(height: 8),

              // Title
              Text(
                title.tr(),
                textAlign: TextAlign.center,
              ).boldText(
                titleColor ?? Colors.black87,
                AppDimensions.d22,
                fontWeight: FontWeight.w600,
              ),
              AppSpacing.h12,

              // Scrollable Description with max height constraint
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.4, // 40% of screen height
                ),
                child: SingleChildScrollView(
                  child: Text(
                    description.tr(),
                  ).semiBoldText(
                    Colors.black54,
                    AppDimensions.d15,
                    align: dismissible ? TextAlign.center : TextAlign.left,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onPrimaryPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            primaryButtonBgColor ?? const Color(0xFF8C82F9),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(primaryButtonText.tr())
                          .regularText(AppColors.whiteColor, AppDimensions.d14),
                    ),
                  ),
                  AppSpacing.w12,
                  if (secondaryButtonText != null)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onSecondaryPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              secondaryButtonBgColor ?? const Color(0xFF8C82F9),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(secondaryButtonText.tr()).semiBoldText(
                          Colors.black54,
                          AppDimensions.d15,
                          align: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}