import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'home_spot_container.dart';

class HomePlate extends RectangleComponent {
  HomePlate({
    required double size,
    required Vector2 position,
    required Paint homeSpotColor,
  }) : super(
          size: Vector2.all(size),
          position: position,
          paint: Paint()..color = Colors.white,
          children: [
            RectangleComponent(
              size: Vector2.all(size),
              paint: Paint()
                ..color = Colors.transparent
                ..style = PaintingStyle.stroke
                ..strokeWidth = 4
                ..color = Colors.black.withOpacity(0.2),
            ),
            HomeSpotContainer(
              size: size / 1.5,
              position: position / 1.5,
              homeSpotColor: homeSpotColor,
              radius: size / 8,
            ),
          ],
        );
}