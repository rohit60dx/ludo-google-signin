// ignore_for_file: deprecated_member_use

import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:ludo_assignment/constants/app_colors.dart';
import 'package:ludo_assignment/constants/app_dimensions.dart';
import 'package:ludo_assignment/constants/app_extensions.dart';

class CommonDialogAppExit extends StatelessWidget {
  const CommonDialogAppExit({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
      child: AlertDialog(
        title: const Text("do_you_want_exit").boldText(
          AppColors.color150B3D,
          AppDimensions.d14,
        ),
        backgroundColor: Colors.white60.withOpacity(0.8),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: const Text('cancel').regularText(
              AppColors.color150B3D,
              AppDimensions.d12,
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text("exit").regularText(
              AppColors.color150B3D,
              AppDimensions.d12,
            ),
          ),
        ],
      ),
    );
  }
}
