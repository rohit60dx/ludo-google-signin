import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/helper/decoration.dart';


extension ExtendText on Text {
  regularText(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor, }) {
    return Text(data!.tr(),
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
          textSize.sp,
          color,
          fontWeight ?? FontWeight.w400,
          decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,
        ));
  }


  regularTextNoTr(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor, }) {
    return Text(data!,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
          textSize.sp,
          color,
          fontWeight ?? FontWeight.w400,
          decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,
        ));
  }


  mediumText(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!.tr(),
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
            textSize.sp, color, fontWeight ?? FontWeight.w500, decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,));
  }



   mediumTextNoTr(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
            textSize.sp, color, fontWeight ?? FontWeight.w500, decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,));
  }

  semiBoldText(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!.tr(),
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
            textSize.sp, color, fontWeight ?? FontWeight.w600, decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,));
  }




semiBoldTextNoTr(Color color, double textSize,
      {TextAlign? align, maxLines, overflow, FontWeight? fontWeight, TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
            textSize, color, fontWeight ?? FontWeight.w600, decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,));
  }



  boldText(Color color, double textSize,
      {TextAlign? align,
      maxLines,
      overflow,
      FontWeight? fontWeight,
      TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!.tr(),
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
          textSize,
          color,
          fontWeight ?? FontWeight.w700,
          decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,
        ));
  }




    boldTextNoTr(Color color, double textSize,
      {TextAlign? align,
      maxLines,
      overflow,
      FontWeight? fontWeight,
      TextDecoration? decoration,
      Color? decorationColor}) {
    return Text(data!,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: align,
        style: ViewDecoration.textStyle(
          textSize,
          color,
          fontWeight ?? FontWeight.w700,
          decoration: decoration ?? TextDecoration.none,
          decorationColor: decorationColor ?? AppColors.transparentColor,
        ));
  }
}
