import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'home_plate.dart';

class Home extends RectangleComponent {
  Home({
    required double size,
    required Paint? paint,
    required Paint homeSpotColor,
    List<Component>? children,
  }) : super(
          size: Vector2.all(size),
          paint: paint ?? Paint(),
          children: [
            RectangleComponent(
              size: Vector2.all(size),
              paint: Paint()
                ..color = Colors.transparent
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1.0
                ..color = Colors.transparent,
            ),
            HomePlate(
              size: size / 1.5,
              position: Vector2.all(size / 2 - size / 3),
              homeSpotColor: homeSpotColor,
            ),
          ],
        );

  @override
  void setColor(Color color, {Object? paintId}) {
    if (paint.color != color) {
      paint.color = color;
    }
  }
}