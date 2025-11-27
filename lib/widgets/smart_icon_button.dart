// ignore_for_file: use_super_parameters, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class SmartIconButton extends StatelessWidget {
  String icon;
  double? height;
  double? width;
  bool? circleCrop = false;
  Color? circleBorderColor;
  double? circleBorderWidth;
  BoxFit? fit;

  double? radius = 100.0;
  bool? showPlaceHolderShimmer;
  final VoidCallback? onPressed;
  EdgeInsetsGeometry? padding;
  Color? iconColor;
  SmartIconButton({
    Key? key,
    this.onPressed,
    this.icon = AppImages.icBackArrow,
    this.height,
    this.width,
    this.circleCrop,
    this.circleBorderColor,
    this.circleBorderWidth,
    this.fit,
    this.radius,
    this.showPlaceHolderShimmer = false,
    this.padding,
    this.iconColor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: padding ?? EdgeInsets.zero,
      constraints: BoxConstraints(),
      style: const ButtonStyle(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: onPressed ?? () => NavigationService.goBack(),
      icon: ImageView(
        color: iconColor ?? AppColors.blackColor ,
        height: height ?? AppDimensions.d24.h,
        width: width ?? AppDimensions.d24.w,
        path: icon,
        circleCrop: circleCrop ?? false,
        circleBorderColor: circleBorderColor ?? AppColors.transparentColor,
        circleBorderWidth: circleBorderWidth ?? AppDimensions.d0.h,
        fit: fit ?? BoxFit.cover,
        radius: radius ?? AppDimensions.d100.r,
        showPlaceHolderShimmer: showPlaceHolderShimmer ?? false,
      ),
    );
  }
}
