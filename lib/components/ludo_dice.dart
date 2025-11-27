import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/dice_face_component.dart';
import 'package:ludo_assignment/views/ludo/ludo.dart';
import 'package:provider/provider.dart';
import '../provider/ludo_provider.dart';

class LudoDice extends PositionComponent with TapCallbacks, HasGameReference<Ludo> {
  final double faceSize;
  final bool isMyDice;
  late DiceFaceComponent diceFace;
  bool isRolling = false;
  int lastDiceValue = 1;

  LudoDice({
    required this.faceSize,
    this.isMyDice = true,
  }) {
    size = Vector2.all(faceSize);
    diceFace = DiceFaceComponent(faceSize: faceSize, diceValue: 1);
    add(diceFace);
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (!isMyDice) return;
    
    final provider = Provider.of<LudoProvider>(game.context, listen: false);
    if (provider.isMyTurn && !provider.isDiceRolled && !isRolling) {
      _animateRoll();
      provider.rollDice();
    }
  }

  void _animateRoll() {
    isRolling = true;
    
    // Scale animation
    add(
      ScaleEffect.to(
        Vector2.all(1.2),
        EffectController(
          duration: 0.1,
          reverseDuration: 0.1,
          curve: Curves.easeInOut,
        ),
        onComplete: () {
          isRolling = false;
        },
      ),
    );
    
    // Rotation animation
    add(
      RotateEffect.by(
        3.14159 * 2, // 360 degrees
        EffectController(duration: 0.2),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    final provider = Provider.of<LudoProvider>(game.context, listen: false);
    
    // Update dice value with animation
    if (lastDiceValue != provider.diceValue) {
      lastDiceValue = provider.diceValue;
      diceFace.updateDiceValue(provider.diceValue);
    }
    
    // Visual feedback based on turn and state
    if (isMyDice) {
      if (!provider.isMyTurn) {
        // Not my turn - gray out
        // opacity = 0.5;
      } else if (provider.isDiceRolled) {
        // Already rolled - slightly dimmed
        // opacity = 0.8;
      } else {
        // My turn, can roll - full brightness with pulse
        // opacity = 1.0;
        if (!isRolling && provider.isMyTurn) {
          _addPulseEffect();
        }
      }
    } else {
      // Opponent's dice
      // opacity = provider.isMyTurn ? 0.5 : 1.0;
    }
  }

  void _addPulseEffect() {
    // Remove existing pulse effects to avoid stacking
    children.whereType<OpacityEffect>().forEach((effect) => effect.removeFromParent());
    
    // Add subtle pulse effect
    add(
      OpacityEffect.to(
        0.7,
        EffectController(
          duration: 0.8,
          reverseDuration: 0.8,
          infinite: true,
          curve: Curves.easeInOut,
        ),
      ),
    );
  }
}