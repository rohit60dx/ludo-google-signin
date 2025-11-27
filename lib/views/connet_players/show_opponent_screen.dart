import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/views/ludo/ludo_board_screen.dart';

class ShowOppanentScreen extends StatefulWidget {
  final Map<String, dynamic> arguments;
  const ShowOppanentScreen({super.key, required this.arguments});

  @override
  State<ShowOppanentScreen> createState() => _ShowOppanentScreenState();
}

class _ShowOppanentScreenState extends State<ShowOppanentScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.ludoBoardScreen,
        arguments: LudoBoardScreen(
          gameRoomId: widget.arguments['gameRoomId'],
          opponentData: widget.arguments['opponent'],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var opponent = widget.arguments['opponent'];
    String myImage =
        SharedPrefs.prefs?.getString(SharedPrefs.profilePicture) ?? "";

    return Scaffold(
      backgroundColor: const Color(0xFF1E2246),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
          ), // Padding to prevent edge touch
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround, // Better spacing
            children: [
              // ME
              Expanded(child: _avatar(myImage, "You")), // Wrap in Expanded

              Text(
                "VS",
                style: TextStyle(
                  fontSize: 40.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),

              // OPPONENT
              Expanded(
                child: _avatar(opponent['image'], opponent['name']),
              ), // Wrap in Expanded
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(String? url, String name) {
    bool hasValidImage =
        url != null &&
        url.isNotEmpty &&
        url.startsWith('http') &&
        !url.contains('Guest Player');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 40.r,
          backgroundColor: Colors.blueGrey,
          backgroundImage: hasValidImage ? NetworkImage(url!) : null,
          child: hasValidImage
              ? null
              : Icon(Icons.person, color: Colors.white, size: 50),
        ),
        SizedBox(height: 10.h),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 16.sp),
        ),
      ],
    );
  }
}
