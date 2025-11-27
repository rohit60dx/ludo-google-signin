// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class DrawerConfig {
  final Color headerBackgroundColor;
  final Color headerTextColor;
  final Color drawerBackgroundColor;
  final String headerImagePath; 
  final List<DrawerOptionConfig> options;
  final bool isDeleteAccount; 
  String appVersion = "";
  DrawerConfig({
    required this.headerBackgroundColor,
    required this.headerTextColor,
    required this.drawerBackgroundColor,
    required this.headerImagePath,
    required this.options,
    this.isDeleteAccount = false, 
    this.appVersion = "",
  });
}

class DrawerOptionConfig {
  final String title;
  final Color textColor;
  final IconData? icon; // Optional icon
  final Color? iconColor;
  final String? imagePath; // Optional image
  final VoidCallback onTap;

  const DrawerOptionConfig({
    required this.title,
    required this.textColor,
    this.icon,
    this.iconColor,
    this.imagePath,
    required this.onTap,
  });
}

class CustomRightDrawer extends StatelessWidget {
  final DrawerConfig config;
  final String userName;
  final String userEmail;

  const CustomRightDrawer({
    super.key,
    required this.config,
    required this.userName,
    required this.userEmail,
  });

  @override
  Widget build(BuildContext context) {
    // Separate main options and delete option
    List<DrawerOptionConfig> mainOptions = config.options
        .where((option) => option.title != 'delete_account')
        .toList();
    DrawerOptionConfig? deleteOption = config.options.cast<DrawerOptionConfig?>().firstWhere(
      (option) => option?.title == 'delete_account',
      orElse: () => null,
    );


    

    return Drawer(
      backgroundColor: config.drawerBackgroundColor,
      width: MediaQuery.of(context).size.width * 0.75,
      child: Column(
        children: [
          // Header remains the same
          DrawerHeader(
            decoration: BoxDecoration(
              color: config.headerBackgroundColor,
            ),
            child: Row(
              children: [
                ImageView(
                  height: AppDimensions.d60.h,
                  width: AppDimensions.d60.h,
                  path: config.headerImagePath,
                  circleCrop: true,
                  showPlaceHolderShimmer: true,
                  fit: BoxFit.cover,
                ),
                AppSpacing.w16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        userName,
                      ).boldTextNoTr(
                        config.headerTextColor,
                        AppDimensions.d20,
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppSpacing.h4,
                      Text(
                        userEmail,
                      ).mediumTextNoTr(
                        config.headerTextColor.withOpacity(0.7),
                        AppDimensions.d15,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Scrollable main options (if delete is present, exclude it)
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: mainOptions.length,
              separatorBuilder: (context, index) =>  AppSpacing.h1,
              itemBuilder: (context, index) {
                final option = mainOptions[index];
                return _DrawerOption(
                  title: option.title,
                  textColor: option.textColor,
                  icon: option.icon,
                  iconColor: option.iconColor,
                  imagePath: option.imagePath,
                  onTap: option.onTap,
                );
              },
            ),
          ),
          // Fixed delete account at bottom if isDeleteAccount is true and option exists
          if (config.isDeleteAccount && deleteOption != null) ...[
            
            Divider(height: 1, thickness: 1, color: AppColors.color737373.withOpacity(0.1)),
            _DrawerOption(
              title: deleteOption.title,
              textColor: deleteOption.textColor,
              icon: deleteOption.icon,
              iconColor: deleteOption.iconColor,
              imagePath: deleteOption.imagePath,
              onTap: deleteOption.onTap,
              isDelete: true, // Optional: for extra styling if needed
            ),

            Divider(height: 1, thickness: 1, color: AppColors.color737373.withOpacity(0.1)),
              AppSpacing.h10,
            config.appVersion.isNotEmpty?
            Text(
              "App Version: v${config.appVersion}",
            ).semiBoldTextNoTr(
              AppColors.color737373,
              AppDimensions.d14,
              align: TextAlign.center,
            ) : SizedBox.shrink(),
             AppSpacing.h10,
            SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
          ],
        ],
      ),
    );
  }
}

class _DrawerOption extends StatelessWidget {
  final String title;
  final Color textColor;
  final IconData? icon;
  final Color? iconColor;
  final String? imagePath;
  final VoidCallback onTap;
  final bool isDelete; // Added for delete styling if needed

  const _DrawerOption({
    required this.title,
    required this.textColor,
    this.icon,
    this.iconColor,
    this.imagePath,
    required this.onTap,
    this.isDelete = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: imagePath != null
          ? Image.asset(
              imagePath!,
              width: AppDimensions.d24.w,
              height: AppDimensions.d24.h,
              color: iconColor,
              colorBlendMode: BlendMode.srcIn,
            )
          : Icon(
              icon,
              size: AppDimensions.d24.h,
              color: iconColor,
            ),
      title: Text(
        title,
      ).semiBoldText(
        textColor,
        AppDimensions.d16,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
      tileColor: isDelete ? Colors.white.withOpacity(0.05) : null, // Optional red tint for delete
    );
  }
}

extension TextExtension on String {
  Widget boldText(Color color, double fontSize,
      {FontWeight fontWeight = FontWeight.normal}) {
    return Text(
      this,
    ).semiBoldText(
      color,
      fontSize,
      fontWeight: fontWeight,
      overflow: TextOverflow.ellipsis,
    );
  }
}