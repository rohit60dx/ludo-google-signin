// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ludo_assignment/constants/app_colors.dart';

class GradientContainer extends StatelessWidget {
  final Color leftColor;
  final Color rightColor;
  double? height;
  double? width;
  final double radius;
  final Widget child;
  EdgeInsetsGeometry? padding;
  AlignmentGeometry? alignment;
  EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  GradientContainer(
      {super.key,
      required this.leftColor,
      required this.rightColor,
      this.height,
      this.width,
      required this.radius,
      required this.child,
      this.padding,
      this.alignment,
      this.margin,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap ?? null,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        margin: margin,
        alignment: alignment,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [leftColor, rightColor],
          ),
          border: Border(
            right: BorderSide(
                color: AppColors.blackColor.withOpacity(0.3), width: 0.2),
            bottom: BorderSide(
                color: AppColors.blackColor.withOpacity(0.3), width: 0.2),
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}
