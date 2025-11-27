import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/game_state.dart';
import 'package:ludo_assignment/views/ludo/ludo.dart';
// Ensure you copy this file too

class UpperController extends RectangleComponent with HasGameReference<Ludo> {
  UpperController({
    required double width,
    required double height,
    Vector2? position,
  }) : super(
          size: Vector2(width, height),
          paint: Paint()..color = Colors.transparent,
        ) {
    final double innerWidth = width * 0.45;
    final double innerHeight = height;

    // Player 2 (Red) Area - Top Left
    final leftInfo = RectangleComponent(
        size: Vector2(innerWidth, innerHeight),
        position: Vector2(0, 0),
        paint: Paint()..color = Colors.transparent, // Background
        children: [
           // Add Red Avatar/Info here
           RectangleComponent(
             size: Vector2(innerWidth, innerHeight),
             paint: Paint()..color = GameState().red.withOpacity(0.3)
           )
        ]
    );

    // Player 3 (Green) Area - Top Right
    final rightInfo = RectangleComponent(
        size: Vector2(innerWidth, innerHeight),
        position: Vector2(width - innerWidth, 0),
        paint: Paint()..color = Colors.transparent,
        children: [
           // Add Green Avatar/Info here
           RectangleComponent(
             size: Vector2(innerWidth, innerHeight),
             paint: Paint()..color = GameState().green.withOpacity(0.3)
           )
        ]
    );

    addAll([leftInfo, rightInfo]);
    this.position = position ?? Vector2.zero();
  }
}