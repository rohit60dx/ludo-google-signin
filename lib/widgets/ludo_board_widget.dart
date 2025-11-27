import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LudoBoardWidget extends StatelessWidget {
  const LudoBoardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Board Size Calculation (Square)
    double boardSize = 1.sw - 20.w; 
    double cellSize = boardSize / 15; // 15 cells hotay hain row/col me

    return SizedBox(
      width: boardSize,
      height: boardSize,
      child: Column(
        children: [
          // === TOP SECTION (Red - Path - Green) ===
          Expanded(
            flex: 6,
            child: Row(
              children: [
                // Red Home
                _buildHomeBase(Colors.red, Icons.star_border),
                // Vertical Path Top
                Expanded(flex: 3, child: _buildVerticalPath(cellSize, Colors.red, isTop: true)),
                // Green Home
                _buildHomeBase(Colors.green, Icons.star_border),
              ],
            ),
          ),

          // === MIDDLE SECTION (Horizontal Paths + Center) ===
          Expanded(
            flex: 3,
            child: Row(
              children: [
                _buildHorizontalPath(cellSize, Colors.red, isLeft: true),
                _buildCenterHome(), // Colorful Center Triangle
                _buildHorizontalPath(cellSize, Colors.yellow, isLeft: false),
              ],
            ),
          ),

          // === BOTTOM SECTION (Blue - Path - Yellow) ===
          Expanded(
            flex: 6,
            child: Row(
              children: [
                // Blue Home
                _buildHomeBase(Colors.blue, Icons.star_border),
                // Vertical Path Bottom
                Expanded(flex: 3, child: _buildVerticalPath(cellSize, Colors.blue, isTop: false)),
                // Yellow Home
                _buildHomeBase(Colors.yellow, Icons.star_border),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPER METHODS ---

  // 1. Home Base (The big colored squares with 4 circles)
  Widget _buildHomeBase(Color color, IconData icon) {
    return Expanded(
      flex: 6,
      child: Container(
        color: color,
        padding: EdgeInsets.all(15.w),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(10.w),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(4, (index) => CircleAvatar(
                backgroundColor: color,
                child: const Icon(Icons.location_on, color: Colors.white, size: 18),
              )),
            ),
          ),
        ),
      ),
    );
  }

  // 2. Vertical Paths (White strips)
  Widget _buildVerticalPath(double cellSize, Color color, {required bool isTop}) {
    return Column(
      children: List.generate(6, (row) {
        return Expanded(
          child: Row(
            children: List.generate(3, (col) {
              Color cellColor = Colors.white;
              
              // Colored Safe Path Logic
              if (col == 1 && row > 0) cellColor = color; // Home run path
              if (isTop && row == 1 && col == 2) cellColor = Colors.grey.shade300; // Star safe spot (example)
              if (!isTop && row == 4 && col == 0) cellColor = Colors.grey.shade300;

              return Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: cellColor,
                    border: Border.all(color: Colors.black12, width: 0.5),
                  ),
                  child: Center(
                    // Show Star on safe spots
                    child: (cellColor == Colors.grey.shade300) 
                      ? const Icon(Icons.star, color: Colors.grey, size: 12) 
                      : null
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  // 3. Horizontal Paths
  Widget _buildHorizontalPath(double cellSize, Color color, {required bool isLeft}) {
    return Expanded(
      flex: 6,
      child: Column(
        children: List.generate(3, (row) {
          return Expanded(
            child: Row(
              children: List.generate(6, (col) {
                Color cellColor = Colors.white;
                // Simple Logic for coloring the path
                if (row == 1 && col > 0) cellColor = color; // Middle line color
                
                return Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: cellColor,
                      border: Border.all(color: Colors.black12, width: 0.5),
                    ),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }

  // 4. Center Home (The triangles)
  Widget _buildCenterHome() {
    return Expanded(
      flex: 3,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          // Gradient logic to make 4 triangles would go here (CustomPainter is better for triangles)
          // Using a simple placeholder for now visually similar to image
        ),
        child: Stack(
          children: [
            // Triangles using Colors
            Positioned.fill(child: CustomPaint(painter: CenterTrianglePainter()))
          ],
        ),
      ),
    );
  }
}

// Draw the Center Triangles
class CenterTrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    
    final paintRed = Paint()..color = Colors.red;
    final paintGreen = Paint()..color = Colors.green;
    final paintBlue = Paint()..color = Colors.blue;
    final paintYellow = Paint()..color = Colors.yellow;

    // Draw Triangles
    canvas.drawPath(Path()..moveTo(0, 0)..lineTo(center.dx, center.dy)..lineTo(0, size.height)..close(), paintRed); // Left (Actually Red is top usually, adjusting for layout)
    canvas.drawPath(Path()..moveTo(0, 0)..lineTo(size.width, 0)..lineTo(center.dx, center.dy)..close(), paintGreen); // Top
    canvas.drawPath(Path()..moveTo(size.width, 0)..lineTo(size.width, size.height)..lineTo(center.dx, center.dy)..close(), paintYellow); // Right
    canvas.drawPath(Path()..moveTo(0, size.height)..lineTo(size.width, size.height)..lineTo(center.dx, center.dy)..close(), paintBlue); // Bottom
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}