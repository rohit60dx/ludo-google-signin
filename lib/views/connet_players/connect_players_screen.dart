// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/provider/challange_provider.dart';
import 'package:provider/provider.dart'; // Provider access ke liye

class ConnectPlayersScreen extends StatefulWidget {
  final int entryFee;
  const ConnectPlayersScreen({super.key, required this.entryFee});

  @override
  State<ConnectPlayersScreen> createState() => _ConnectPlayersScreenState();
}

class _ConnectPlayersScreenState extends State<ConnectPlayersScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  String myImage = "";

  @override
  void initState() {
    super.initState();
    myImage = SharedPrefs.prefs?.getString(SharedPrefs.profilePicture) ?? "";
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  
    final provider = Provider.of<ChallangeProvider>(context, listen: false);

    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) async {
         await provider.cancelSearch();
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(child: Container(color: const Color(0xFF2A2E5B))),

            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                   // Radar Waves
                   ...List.generate(3, (index) {
                     return AnimatedBuilder(
                       animation: _controller,
                       builder: (context, child) {
                         double size = 150.w + (index * 60) * _controller.value;
                         double opacity = 1.0 - _controller.value;
                         return Container(
                            width: size, height: size,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withOpacity(opacity), width: 1),
                            ),
                         );
                       },
                     );
                   }),
                   
                   CircleAvatar(
                     radius: 40.r,
                     backgroundImage: NetworkImage(myImage.isNotEmpty ? myImage : "https://i.pravatar.cc/300"),
                   ),
                ],
              ),
            ),
            
            Positioned(
              bottom: 50.h, left: 0, right: 0,
              child: Column(
                children: [
                  Text("Searching for Opponent...", style: TextStyle(color: Colors.white, fontSize: 18.sp)),
                  Text("Entry: ${widget.entryFee} Coins", style: TextStyle(color: Colors.yellowAccent)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}