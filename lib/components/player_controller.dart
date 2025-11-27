// player_controller.dart
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/ludo_dice.dart';

class PlayerController extends PositionComponent {
  final Color color;
  final String playerName;
  final bool isMe;
  final bool showDice;

  PlayerController({
    required this.color,
    required this.playerName,
    required this.isMe,
    this.showDice = false,
    required Vector2 position,
    required Vector2 size,
  }) : super(position: position, size: size);

  @override
  Future<void> onLoad() async {
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = color.withOpacity(0.2),
    ));

    if (showDice) {
      final dice = LudoDice(faceSize: size.y * 0.7);
      dice.position = Vector2(size.x / 2 - dice.size.x / 2, size.y * 0.15);
      add(dice);
    }

    // Player Name
    add(TextComponent(
      text: playerName,
      position: Vector2(size.x / 2, size.y - 30),
      anchor: Anchor.center,
      textRenderer: TextPaint(style: TextStyle(color: Colors.black87, fontSize: 16)),
    ));
  }
}