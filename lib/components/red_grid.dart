import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/arrow_icon.dart';
import 'package:ludo_assignment/components/game_state.dart';
import 'package:ludo_assignment/components/spot.dart';
import 'package:ludo_assignment/components/spot_manager.dart' hide Spot;
import 'package:ludo_assignment/components/star_component.dart';

class RedGridComponent extends PositionComponent {
  final bool showId;

  RedGridComponent({
    required Vector2 size, // Changed to Vector2 to get W & H
    this.showId = false,
  }) : super(size: size) {
    _createGrid();
  }

  void _createGrid() {
    int numberOfRows = 3;
    int numberOfColumns = 6;

    // Correct Cell Size Calculation
    double cellSize = size.x / numberOfColumns;
    
    // Arrow logic
    double arrowSize = cellSize * 0.6;
    Vector2 arrowPosition = Vector2(cellSize * 1.2, cellSize * 1.2); // Adjust visually

    for (int col = 0; col < numberOfColumns; col++) {
      for (int row = 0; row < numberOfRows; row++) {
        var color = Colors.white;
        // Logic for Red Path Coloring
        if (row == 0 && col == 1 || row == 1 && col > 0) {
          color = GameState().red;
        }

        String uniqueId = 'R$col$row';

        var rectangle = Spot(
          uniqueId: uniqueId,
          position: Vector2(col * cellSize, row * cellSize),
          size: Vector2.all(cellSize),
          paint: Paint()..color = color,
          children: [
            RectangleComponent(
              size: Vector2.all(cellSize),
              paint: Paint()
                ..color = Colors.transparent
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1.0
                ..color = Colors.black,
              children: [
                if (col == 2 && row == 2)
                  StarComponent(
                    size: Vector2(cellSize, cellSize),
                    position: Vector2.zero(),
                  ),
                if (col == 1 && row == 1) // Arrow start for Red
                  ArrowIconComponent(
                    point: 'east',
                    size: arrowSize,
                    position: Vector2(cellSize * 0.2, cellSize * 0.2),
                    fillColor: Colors.white, // Arrow usually white on colored path
                  ),
                if (showId)
                  TextComponent(
                    text: uniqueId,
                    position: Vector2(cellSize/2, cellSize/2),
                    anchor: Anchor.center,
                    textRenderer: TextPaint(style: TextStyle(fontSize: 8, color: Colors.black)),
                  ),
              ],
            ),
          ],
        );
        add(rectangle);
      }
    }
  }
}