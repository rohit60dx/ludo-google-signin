// ignore_for_file: unused_import

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool isIndividual = false;

  @override
  void initState() {
    Timer.periodic(const Duration(seconds: 2), (timer) {
     timer.cancel();
      navigation();
      
    });
    super.initState();
  }

  void navigation() {
//  NavigationService.navigateReplacementTo(AppRoutes.loginPage);
    if (SharedPrefs.prefs!.getBool(SharedPrefs.isLogin) == true) {
      NavigationService.navigateAndRemoveUntil(AppRoutes.challengeScreen,
         );
    } else {
      NavigationService.navigateReplacementTo(AppRoutes.loginPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ImageView(path: AppImages.bgSplash, fit: BoxFit.cover),
          ),

          Center(
            child: CircleAvatar(
              radius: AppDimensions.d120.r,
              backgroundColor: Colors.transparent,
              child: ImageView(path: AppImages.appLogo, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}
