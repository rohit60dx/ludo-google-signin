import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/provider/base_provider.dart';
import 'package:ludo_assignment/provider/login_provider.dart';
import 'package:ludo_assignment/views/base_view.dart';
import 'package:ludo_assignment/widgets/custom_circular_bar.dart';
import 'package:ludo_assignment/widgets/custom_shape.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<LoginProvider>(
      onModelReady: (provider) {
        // provider.logout();
       
      },
      builder: (BuildContext context, provider, _) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: ImageView(path: AppImages.bgSplash, fit: BoxFit.cover),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: AppDimensions.d10.h,
                  mainAxisAlignment: .center,
                  children: [
                    CircleAvatar(
                      radius: AppDimensions.d120.r,
                      backgroundColor: Colors.transparent,
                      child: ImageView(
                        path: AppImages.appLogo,
                        fit: BoxFit.contain,
                      ),
                    ),
                    loginAsGestButton(provider),
                    loginWithGoole(provider)
                  ],
                ),
              ),

              if (provider.state == ViewState.Busy) const CustomCircularBar(),
            ],
          ),
        );
      },
    );
  }

  Widget loginAsGestButton(LoginProvider provider) {
    return CustomShape(
      onTap: () => provider.loginAsGuest(),
      height: AppDimensions.d54.h,
      radius: BorderRadius.all(Radius.circular(AppDimensions.d10.r)),
      backgroundColor: AppColors.whiteColor,
      child: Row(
        spacing: AppDimensions.d10.w,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.supervised_user_circle_rounded),

          Text(
            "login_as_guest",
          ).semiBoldText(AppColors.blackColor, AppDimensions.d16),
        ],
      ),
    );
  }

  Widget loginWithGoole(LoginProvider provider) {
    return CustomShape(
      onTap: () => provider.loginWithGoogle(),
      height: AppDimensions.d54.h,
      radius: BorderRadius.all(Radius.circular(AppDimensions.d10.r)),
      backgroundColor: AppColors.primaryColor,
      child: Row(
        spacing: AppDimensions.d10.w,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          CircleAvatar(child: Icon(Icons.g_mobiledata)),

          Text(
            "login_with_google_account",
          ).semiBoldText(AppColors.blackColor, AppDimensions.d16),
        ],
      ),
    );
  }
}
