// ignore_for_file: deprecated_member_use

import 'package:another_flushbar/flushbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/services/navigation_service.dart';

import '../widgets/image_view.dart';
class DialogHelper {
  static Flushbar<dynamic>? myFlushBar;

  /// Show a flushbar message
  static void message(String message, {Color? color, Color? bgColor}) {
    // Safely dismiss if another flushbar is already showing
    dismissFlushBar();

    myFlushBar = Flushbar(
      messageText: SizedBox(
        width: double.infinity,
        child: Row(
          children: [
            ImageView(path: AppImages.icInfoCircle, color: color),
            SizedBox(width: AppDimensions.d7.w),
            Expanded(
              child: Text(message).regularText(
                color ?? AppColors.redColor,
                AppDimensions.d16,
              ),
            ),
          ],
        ),
      ),
      messageColor: color ?? AppColors.redColor,
      dismissDirection: FlushbarDismissDirection.VERTICAL,
      flushbarPosition: FlushbarPosition.TOP,
      flushbarStyle: FlushbarStyle.FLOATING,
      margin: EdgeInsets.fromLTRB(AppDimensions.d20.w, 0.0, AppDimensions.d28.w, 0.0),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.d13.w,
        AppDimensions.d8.h,
        AppDimensions.d12.w,
        AppDimensions.d8.h,
      ),
      borderRadius: BorderRadius.circular(AppDimensions.d10.r),
      backgroundColor: bgColor ?? AppColors.errorRedColor,
      duration: const Duration(seconds: 5),
    );

    // Show safely after the current frame (prevents navigator lock issues)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = NavigationService.navigatorKey.currentContext;
      if (ctx != null && ctx.mounted) {
        myFlushBar!
            .show(ctx)
            .then((_) => myFlushBar = null); // cleanup when dismissed
      }
    });
  }

  /// Dismiss flushbar safely
  static void dismissFlushBar() {
    if (myFlushBar != null && (myFlushBar!.isShowing() ?? false)) {
      myFlushBar!.dismiss();
    }
    myFlushBar = null;
  }

  static final border = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(4),
  );

  /// Dialog with two buttons
  static Future showDialogWithTwoButtons(
    BuildContext context,
    String title,
    String content, {
    String positiveButtonLabel = "yes",
    VoidCallback? positiveButtonPress,
    String negativeButtonLabel = "cancel",
    VoidCallback? negativeButtonPress,
    barrierDismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext buildContext) {
        return AlertDialog(
          title: Text(title)
              .mediumText(AppColors.blackColor, AppDimensions.d14.sp),
          content: Text(content)
              .regularText(AppColors.blackColor, AppDimensions.d16.sp),
          shape: border,
          actions: <Widget>[
            TextButton(
              onPressed: () {
                if (negativeButtonPress != null) {
                  negativeButtonPress();
                } else {
                  Navigator.of(context, rootNavigator: true).pop();
                }
              },
              child: Text(negativeButtonLabel.tr())
                  .mediumText(AppColors.blackColor, 18),
            ),
            TextButton(
              child: Text(positiveButtonLabel.tr())
                  .mediumText(AppColors.blackColor, 18),
              onPressed: () {
                if (positiveButtonPress != null) {
                  positiveButtonPress();
                } else {
                  Navigator.of(context, rootNavigator: true).pop();
                }
              },
            )
          ],
        );
      },
    );
  }

  /// Dialog with single button
  static Future showDialogWithButton(
    BuildContext context,
    String content, {
    String positiveButtonLabel = "ok",
    VoidCallback? positiveButtonPress,
    barrierDismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext buildContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            content: Text(content),
            shape: border,
            actions: <Widget>[
              ElevatedButton(
                child: Text(positiveButtonLabel.tr())
                    .mediumText(AppColors.blackColor, 18),
                onPressed: () {
                  if (positiveButtonPress != null) {
                    positiveButtonPress();
                  } else {
                    Navigator.of(context, rootNavigator: true).pop();
                  }
                },
                style: ButtonStyle(
                  elevation: MaterialStateProperty.all(0),
                  backgroundColor: MaterialStateProperty.all(AppColors.whiteColor),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
