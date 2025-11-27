import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'spot_manager.dart';

class Spot extends RectangleComponent {
  final String uniqueId;

  Spot({
    required this.uniqueId,
    required Vector2 position,
    required Vector2 size,
    required Paint paint,
    List<Component>? children,
  }) : super(
          position: position,
          size: size,
          paint: paint,
          children: children,
        );

  @override
  void onMount() {
    super.onMount();
    // SpotManager().registerSpot(uniqueId, this);
  }

  @override
  void onRemove() {
    super.onRemove();
  }

   Vector2 getCenterPosition() {
    return absolutePosition + (size / 2);
  }
}