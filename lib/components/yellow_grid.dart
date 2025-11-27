import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/arrow_icon.dart';
import 'package:ludo_assignment/components/game_state.dart';
import 'package:ludo_assignment/components/spot.dart';
import 'package:ludo_assignment/components/spot_manager.dart' hide Spot;
import 'package:ludo_assignment/components/star_component.dart';


class YellowGridComponent extends PositionComponent {
  final bool showId;

  YellowGridComponent({
    required Vector2 size,
    this.showId = false,
  }) : super(size: size) {
    _createGrid();
  }

  void _createGrid() {
    int numberOfRows = 3;
    int numberOfColumns = 6;

    double cellSize = size.x / numberOfColumns;
    double arrowSize = cellSize * 0.6;

    for (int col = 0; col < numberOfColumns; col++) {
      for (int row = 0; row < numberOfRows; row++) {
        var color = Colors.white;
        // Logic for Yellow Path
        if ((row == 2 && col == 4) || (row == 1 && col < 5)) {
          color = GameState().yellow;
        }

        String uniqueId = 'Y$col$row';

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
                if (row == 0 && col == 3)
                  StarComponent(
                    size: Vector2(cellSize, cellSize),
                    position: Vector2.zero(),
                  ),
                if (col == 5 && row == 1) // Arrow for Yellow
                  ArrowIconComponent(
                    point: 'west',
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