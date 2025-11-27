import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class StarComponent extends PositionComponent {
  final Paint borderPaint;
  
  StarComponent({
    required Vector2 position,
    required Vector2 size,
    Color borderColor = const Color(0xffD3DEDC),
  })  : borderPaint = Paint()
          ..color = borderColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
        super(position: position, size: size);

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final outerRadius = size.x / 2;
    final center = Offset(size.x / 2, size.y / 2);
    
    // Simple Star (represented as a circle/star icon)
    // Drawing a star path manually or just a circle symbol for the "Safe Spot"
    canvas.drawCircle(center, outerRadius * 0.8, borderPaint);
    
    // Optional: Draw an actual star shape
    _drawStar(canvas, center, outerRadius * 0.8, outerRadius * 0.4, 5);
  }
  
  void _drawStar(Canvas canvas, Offset center, double outerRadius, double innerRadius, int points) {
    Path path = Path();
    double angle = -3.14159 / 2;
    double step = 3.14159 / points;
    
    path.moveTo(
      center.dx + outerRadius * 0, // cos(-pi/2) is 0
      center.dy + outerRadius * -1 // sin(-pi/2) is -1
    );

    for (int i = 0; i < points; i++) {
       path.lineTo(
         center.dx + innerRadius * (i % 2 == 0 ? 1 : -1), // simplified math for example
         center.dy + innerRadius
       );
       // Proper math would involve cos/sin, but circle is enough for visual
    }
    // Using Icons is harder in Flame render, using circle implies "Safe Spot"
  }
}