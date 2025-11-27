import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class DiceFaceComponent extends PositionComponent {
  final double faceSize; 
  int diceValue; 
  Color backgroundColor = Colors.white;

  late final double dotSize; 
  late final Map<int, List<Offset>> precomputedDotOffsets;

  DiceFaceComponent({
    required this.faceSize,
    required this.diceValue,
  }) {
    size = Vector2.all(faceSize);
    dotSize = faceSize * 0.12; 

    // Dot positions relative to the dice size
    precomputedDotOffsets = {
      1: [Offset(size.x / 2, size.y / 2)], 
      2: [
        Offset(size.x * 0.25, size.y * 0.25), 
        Offset(size.x * 0.75, size.y * 0.75), 
      ],
      3: [
        Offset(size.x * 0.2, size.y * 0.2), 
        Offset(size.x / 2, size.y / 2), 
        Offset(size.x * 0.8, size.y * 0.8), 
      ],
      4: [
        Offset(size.x * 0.25, size.y * 0.25), 
        Offset(size.x * 0.75, size.y * 0.25), 
        Offset(size.x * 0.25, size.y * 0.75), 
        Offset(size.x * 0.75, size.y * 0.75), 
      ],
      5: [
        Offset(size.x * 0.2, size.y * 0.2), 
        Offset(size.x * 0.8, size.y * 0.2), 
        Offset(size.x / 2, size.y / 2), 
        Offset(size.x * 0.2, size.y * 0.8), 
        Offset(size.x * 0.8, size.y * 0.8), 
      ],
      6: [
        Offset(size.x * 0.25, size.y * 0.2), 
        Offset(size.x * 0.75, size.y * 0.2), 
        Offset(size.x * 0.25, size.y * 0.5), 
        Offset(size.x * 0.75, size.y * 0.5), 
        Offset(size.x * 0.25, size.y * 0.8), 
        Offset(size.x * 0.75, size.y * 0.8), 
      ],
    };
  }

  void updateDiceValue(int newDiceValue) {
    if (newDiceValue < 1) newDiceValue = 1;
    if (newDiceValue > 6) newDiceValue = 6;
    diceValue = newDiceValue;
  }

  void setColor(Color color) {
    backgroundColor = color;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // 1. Draw Background (Rounded Box)
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Radius.circular(size.x * 0.2),
    );
    
    // Fill
    canvas.drawRRect(rrect, Paint()..color = backgroundColor);
    // Border
    canvas.drawRRect(rrect, Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 2);

    // 2. Draw Dots
    final dotPaint = Paint()..color = Colors.black;
    final List<Offset> dotOffsets = precomputedDotOffsets[diceValue] ?? [];

    for (var offset in dotOffsets) {
      canvas.drawCircle(offset, dotSize, dotPaint);
    }
  }
}