import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/game_state.dart';
import 'package:ludo_assignment/components/ludo_dice.dart';
import 'package:ludo_assignment/views/ludo/ludo.dart';

class LowerController extends RectangleComponent with HasGameReference<Ludo> {
  LowerController({
    required double width,
    required double height,
    Vector2? position,
  }) : super(
          size: Vector2(width, height),
          paint: Paint()..color = Colors.transparent,
        ) {
    final double innerWidth = width * 0.45;
    final double innerHeight = height;

    // Player 1 (Blue/Me) Area - Bottom Left
    final leftControl = RectangleComponent(
      size: Vector2(innerWidth, innerHeight),
      position: Vector2(0, 0),
      children: [
        // Background
        RectangleComponent(
          size: Vector2(innerWidth, innerHeight),
          paint: Paint()..color = GameState().blue.withOpacity(0.2),
        ),
        // Dice for Player 1
        LudoDice(
          faceSize: innerHeight * 0.8,
          // player: GameState().players[0], // Pass player if needed
        )..position = Vector2(innerWidth * 0.1, innerHeight * 0.1)
      ]
    );

    // Player 4 (Yellow) Area - Bottom Right
    final rightControl = RectangleComponent(
      size: Vector2(innerWidth, innerHeight),
      position: Vector2(width - innerWidth, 0),
      children: [
        RectangleComponent(
          size: Vector2(innerWidth, innerHeight),
          paint: Paint()..color = GameState().yellow.withOpacity(0.2),
        ),
        // Add Dice for Player 4 if 4 player game
      ]
    );

    addAll([leftControl, rightControl]);
    this.position = position ?? Vector2.zero();
  }
}