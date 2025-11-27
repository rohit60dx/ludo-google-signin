import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class ControllerBlock extends PositionComponent {
  final Paint strokePaint;
  final double strokeWidth;
  final bool transparentRight;
  final bool transparentLeft;

  ControllerBlock({
    required Vector2 size,
    required Vector2 position,
    required Paint paint,
    this.strokeWidth = 4.0,
    this.transparentRight = false,
    this.transparentLeft = false,
    List<Component>? children,
  })  : strokePaint = Paint()
          ..color = paint.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth,
        super(size: size, position: position, children: children ?? []);

  @override
  void render(Canvas canvas) {
    // Custom drawing logic for the border boxes
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    canvas.drawRect(rect, Paint()..color = Colors.transparent);
    
    // Draw borders selectively
    if (!transparentLeft) {
      canvas.drawLine(Offset(0, 0), Offset(0, size.y), strokePaint);
    }
    if (!transparentRight) {
      canvas.drawLine(Offset(size.x, 0), Offset(size.x, size.y), strokePaint);
    }
    canvas.drawLine(Offset(0, 0), Offset(size.x, 0), strokePaint); // Top
    canvas.drawLine(Offset(0, size.y), Offset(size.x, size.y), strokePaint); // Bottom
  }
}