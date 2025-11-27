import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/arrow_icon.dart';
import 'package:ludo_assignment/components/game_state.dart' show GameState;
import 'package:ludo_assignment/components/spot.dart';
import 'package:ludo_assignment/components/spot_manager.dart' hide Spot;
import 'package:ludo_assignment/components/star_component.dart';

class GreenGridComponent extends PositionComponent {
  final bool showId;

  GreenGridComponent({
    required Vector2 size,
    this.showId = false,
  }) : super(size: size) {
    _createGrid();
  }

  void _createGrid() {
    int numberOfRows = 6;
    int numberOfColumns = 3;

    double cellSize = size.x / numberOfColumns;
    double arrowSize = cellSize * 0.6;

    for (int col = 0; col < numberOfColumns; col++) {
      for (int row = 0; row < numberOfRows; row++) {
        var color = Colors.white;
        // Logic for Green Path
        if ((row == 1 && col == 2) || (col == 1 && row > 0)) {
          color = GameState().green;
        }

        String uniqueId = 'G$col$row';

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
                if (col == 0 && row == 2)
                  StarComponent(
                    size: Vector2(cellSize, cellSize),
                    position: Vector2.zero(),
                  ),
                if (col == 1 && row == 0) // Arrow for Green
                  ArrowIconComponent(
                    point: 'south',
                    size: arrowSize,
                    position: Vector2(cellSize * 0.2, cellSize * 0.2),
                    fillColor: Colors.white,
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