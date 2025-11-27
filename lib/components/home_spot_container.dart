import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'home_spot.dart';

class HomeSpotContainer extends RectangleComponent {
  HomeSpotContainer({
    required double size,
    required Vector2 position,
    required Paint homeSpotColor,
    required double radius,
  }) : super(
          size: Vector2.all(size),
          position: position,
          paint: Paint()..color = Colors.transparent,
        ) {
    _createHomeSpots(homeSpotColor, radius);
  }

  void _createHomeSpots(Paint homeSpotColor, double radius) {
    String colorCode = _getColorCode(homeSpotColor);

    final positions = [
      Vector2(0, 0),
      Vector2(size.x - radius * 2, 0.0),
      Vector2(0, size.y - radius * 2),
      Vector2(size.x - radius * 2, size.y - radius * 2),
    ];

    for (int slotNumber = 0; slotNumber < 4; slotNumber++) {
      String uniqueId = '$colorCode${slotNumber + 1}';
      HomeSpot homeSpot = HomeSpot(
        radius: radius,
        position: positions[slotNumber],
        paint: homeSpotColor,
        uniqueId: uniqueId,
      );
      add(homeSpot);
    }
  }

  String _getColorCode(Paint paint) {
    Color color = paint.color;
    if (color == const Color(0xffFF5B5B)) return 'RT';
    if (color == const Color(0xFF41B06E)) return 'GT';
    if (color == const Color(0xFF0D92F4)) return 'BT';
    if (color == const Color(0xFFFFD966)) return 'YT';
    return 'U';
  }
}