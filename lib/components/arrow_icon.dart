import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class ArrowIconComponent extends PositionComponent {
  final Paint paint;
  final String point;

  ArrowIconComponent({
    required this.point,
    required double size,
    required Vector2 position,
    Color fillColor = Colors.black,
  })  : paint = Paint()
          ..color = fillColor
          ..style = PaintingStyle.fill,
        super() {
    this.size = Vector2.all(size);
    this.position = position;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final path = Path();
    path.moveTo(size.x / 2, 0); 
    path.lineTo(0, size.y); 
    path.lineTo(size.x, size.y); 
    path.close(); 

    canvas.save();

    switch (point.toLowerCase()) {
      case 'north':
        canvas.rotate(0);
        break;
      case 'south':
        canvas.rotate(3.14159);
        canvas.translate(-size.x, -size.y); // Adjust pivot
        break;
      case 'east':
        canvas.rotate(1.5708);
        canvas.translate(0, -size.x); // Adjust pivot
        break;
      case 'west':
        canvas.rotate(-1.5708);
        canvas.translate(-size.y, 0); // Adjust pivot
        break;
    }

    canvas.drawPath(path, paint);
    canvas.restore();
  }
}