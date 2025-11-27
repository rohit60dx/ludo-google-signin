import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'spot_manager.dart';

/// HomeSpot represents the initial positions where tokens start
/// IDs: BT1-4 (Blue), RT1-4 (Red), GT1-4 (Green), YT1-4 (Yellow)
class HomeSpot extends CircleComponent {
  final String uniqueId;
  static final Paint borderPaint = Paint()
    ..color = Colors.transparent
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.0;

  HomeSpot({
    required double radius,
    required Vector2 position,
    required Paint paint,
    required this.uniqueId,
  }) : super(
          radius: radius,
          position: position,
          paint: paint,
          children: [
            CircleComponent(
              radius: radius,
              paint: borderPaint,
            ),
          ],
        );

 
  Vector2 getCenterPosition() {
    return absolutePosition + Vector2.all(radius);
  }
}