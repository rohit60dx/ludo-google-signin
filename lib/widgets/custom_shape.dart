// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:flutter/material.dart';

class CustomShape extends StatelessWidget {
  Widget? child;
  Color? realStrokeColor;
  double? borderWidth;
  Color? backgroundColor;
  double? width;
  double? height;
  BorderRadiusGeometry? radius;
  bool isChildCenter;
  bool? isButtonDisable = false;
  VoidCallback? onTap;
  EdgeInsetsGeometry? padding;
  EdgeInsetsGeometry? margin;
  BoxShadow? boxShadow;
  CustomShape(
      {super.key,
      required this.child,
      required this.radius,
      required this.backgroundColor,
      this.isChildCenter = true,
      this.width,
      this.height,
      this.isButtonDisable,
      this.borderWidth = 1.0,
      this.realStrokeColor,
      this.onTap,
      this.padding,
      this.margin,
      this.boxShadow});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        margin: margin,
        decoration: BoxDecoration(
            color: isButtonDisable == true
                ? backgroundColor!.withOpacity(0.2)
                : backgroundColor,
            border: realStrokeColor != null
                ? Border.all(color: realStrokeColor!, width: borderWidth!)
                : null,
            boxShadow: boxShadow != null ? [boxShadow!] : [],
            borderRadius: radius!),
        child: isChildCenter ? Center(child: child) : child,
      ),
    );
  }
}
