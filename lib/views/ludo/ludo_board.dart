import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/blue_grid.dart';
import 'package:ludo_assignment/components/green_grid.dart';
import 'package:ludo_assignment/components/ludo_home.dart';
import 'package:ludo_assignment/components/red_grid.dart';
import 'package:ludo_assignment/components/yellow_grid.dart';
import '../../components/game_state.dart';

class LudoBoard extends PositionComponent {
  LudoBoard({
    required double width,
    required double height,
    Vector2? position,
  }) {
    // 15x15 Grid Calculation
    final double unit = width / 15.0;
    
    final double homeSize = unit * 6.0; 
    final double gridWidth = unit * 3.0; 
    final double gridLength = unit * 6.0; 

    // Components Creation
    final redHome = RectangleComponent(
        size: Vector2(homeSize, homeSize),
        position: Vector2(0, 0),
        children: [Home(size: homeSize, paint: Paint()..color = GameState().red, homeSpotColor: Paint()..color = GameState().red)]);

    final greenGrid = RectangleComponent(
        size: Vector2(gridWidth, gridLength),
        position: Vector2(homeSize, 0),
        children: [GreenGridComponent(size: Vector2(gridWidth, gridLength))]);

    final greenHome = RectangleComponent(
        size: Vector2(homeSize, homeSize),
        position: Vector2(homeSize + gridWidth, 0),
        children: [Home(size: homeSize, paint: Paint()..color = GameState().green, homeSpotColor: Paint()..color = GameState().green)]);

    final redGrid = RectangleComponent(
        size: Vector2(gridLength, gridWidth),
        position: Vector2(0, homeSize),
        children: [RedGridComponent(size: Vector2(gridLength, gridWidth))]);

    final centerBox = RectangleComponent(
        size: Vector2(gridWidth, gridWidth),
        position: Vector2(homeSize, homeSize),
        children: [DiagonalRectangleComponent(size: Vector2(gridWidth, gridWidth))]);

    final yellowGrid = RectangleComponent(
        size: Vector2(gridLength, gridWidth),
        position: Vector2(homeSize + gridWidth, homeSize),
        children: [YellowGridComponent(size: Vector2(gridLength, gridWidth))]);

    final blueHome = RectangleComponent(
        size: Vector2(homeSize, homeSize),
        position: Vector2(0, homeSize + gridWidth),
        children: [Home(size: homeSize, paint: Paint()..color = GameState().blue, homeSpotColor: Paint()..color = GameState().blue)]);

    final blueGrid = RectangleComponent(
        size: Vector2(gridWidth, gridLength),
        position: Vector2(homeSize, homeSize + gridWidth),
        children: [BlueGridComponent(size: Vector2(gridWidth, gridLength))]);

    final yellowHome = RectangleComponent(
        size: Vector2(homeSize, homeSize),
        position: Vector2(homeSize + gridWidth, homeSize + gridWidth),
        children: [Home(size: homeSize, paint: Paint()..color = GameState().yellow, homeSpotColor: Paint()..color = GameState().yellow)]);

    addAll([redHome, greenGrid, greenHome, redGrid, centerBox, yellowGrid, blueHome, blueGrid, yellowHome]);

    this.position = position ?? Vector2.zero();
    this.size = Vector2(width, width);
  }
}

class DiagonalRectangleComponent extends PositionComponent {
  DiagonalRectangleComponent({required Vector2 size}) {
    this.size = size;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final center = Offset(rect.width / 2, rect.height / 2);

    Paint yellowPaint = Paint()..color = GameState().yellow;
    Paint redPaint = Paint()..color = GameState().red;
    Paint bluePaint = Paint()..color = GameState().blue;
    Paint greenPaint = Paint()..color = GameState().green;
    Paint borderPaint = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 1.0;

    _drawTriangle(canvas, greenPaint, rect.topLeft, center, rect.topRight);
    _drawTriangle(canvas, yellowPaint, rect.topRight, center, rect.bottomRight);
    _drawTriangle(canvas, bluePaint, rect.bottomRight, center, rect.bottomLeft);
    _drawTriangle(canvas, redPaint, rect.bottomLeft, center, rect.topLeft);
    
    canvas.drawLine(rect.topLeft, rect.bottomRight, borderPaint);
    canvas.drawLine(rect.topRight, rect.bottomLeft, borderPaint);
  }

  void _drawTriangle(Canvas canvas, Paint fill, Offset p1, Offset p2, Offset p3) {
    Path path = Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..lineTo(p3.dx, p3.dy)..close();
    canvas.drawPath(path, fill);
  }
}