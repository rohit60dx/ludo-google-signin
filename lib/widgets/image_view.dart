// ignore_for_file: use_super_parameters

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/widgets/shimmer/network_image_shimmer.dart';

class ImageView extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final File? file;
  final bool? circleCrop;
  final Color? circleBorderColor;
  final double? circleBorderWidth;
  final BoxFit? fit;
  final Color? color;
  final double? radius;
  final bool? showPlaceHolderShimmer;

  const ImageView(
      {Key? key,
      this.path,
      this.width,
      this.height,
      this.file,
      this.circleCrop = false,
      this.circleBorderColor,
      this.circleBorderWidth,
      this.fit,
      this.radius = 100.0,
      this.color,
      this.showPlaceHolderShimmer})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    if (path == null || path == "") {
      imageWidget = Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.placeHolderImage),
            ),
          ));
    } else if (path?.startsWith('http') ?? false) {
      imageWidget = CachedNetworkImage(
        imageUrl: path!,
        height: height,
        width: width,
        fit: fit,
        memCacheWidth: 1000,
        maxWidthDiskCache: 1000,
        errorWidget: (context, url, error) {
          return const Icon(Icons.error);
        },
        placeholder: (context, url) {
          if (showPlaceHolderShimmer == true) {
            return const NetworkImageShimmer();
          } else {
            return Container();
          }
        },
      );
    } else if (path?.startsWith('assets/images/') ?? false) {
      imageWidget = path!.contains(".svg")
          ? SvgPicture.asset(
              path!,
              width: width,
              height: height,
              colorFilter: color != null
                  ? ColorFilter.mode(color!, BlendMode.srcIn)
                  : null,
            )
          : Image.asset(path!,
              width: width, height: height, fit: fit, color: color);
    } else if (file != null) {
      imageWidget = Image.file(file!, width: width, height: height, fit: fit);
    } else {
      imageWidget =
          Image.file(File(path!), width: width, height: height, fit: fit);
    }
    return circleCrop!
        ? Container(
            decoration: BoxDecoration(
              border: Border.all(
                  color: circleBorderColor ?? AppColors.borderGreyColor,
                  width: circleBorderWidth ?? 2), // border color and width
              borderRadius: BorderRadius.circular(
                  radius ?? AppDimensions.d100.r), // same radius as ClipRRect
            ),
            child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(radius ?? AppDimensions.d100.r),
                child: imageWidget))
        : imageWidget;
  }
}
