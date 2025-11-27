// ... imports same as before

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_colors.dart' show AppColors;
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';
import 'package:ludo_assignment/constants/app_images.dart';
import 'package:ludo_assignment/constants/app_spacing.dart';
import 'package:ludo_assignment/provider/base_provider.dart';
import 'package:ludo_assignment/provider/challange_provider.dart';
import 'package:ludo_assignment/views/base_view.dart';
import 'package:ludo_assignment/widgets/custom_circular_bar.dart';
import 'package:ludo_assignment/widgets/image_view.dart';

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ChallangeProvider>(
      onModelReady: (provider) {},
      builder: (BuildContext context, provider, _) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(child: Container(color: AppColors.color00080F)),

              Padding(
                padding: const EdgeInsets.all(16),
                child: SafeArea(
                  child: Column(
                    children: [
                      appBar(),
                      AppSpacing.h10,

                      // 25 Coins Button
                      GestureDetector(
                        onTap: () => provider.findLivePlayer(
                          25,
                          context,
                        ), // 👈 Call This
                        child: ImageView(path: AppImages.entry25),
                      ),

                     AppSpacing.h10,

                      // 50 Coins Button
                      GestureDetector(
                        onTap: () => provider.findLivePlayer(
                          50,
                          context,
                        ), 
                        child: ImageView(path: AppImages.entry50),
                      ),
                    ],
                  ),
                ),
              ),

              if (provider.state == ViewState.Busy) const CustomCircularBar(),
            ],
          ),
        );
      },
    );
  }

  Widget appBar() {
    return Row(
      spacing: AppDimensions.d10.w,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () => null,
          icon: Icon(Icons.keyboard_arrow_left),
          color: AppColors.primaryColor,
        ),
        Expanded(
          child: Text(
            "challenge_&_connect",
          ).mediumText(AppColors.primaryColor, AppDimensions.d16),
        ),
        Icon(Icons.wallet, color: AppColors.primaryColor),
      ],
    );
  }
}
