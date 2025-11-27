import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/components/game_state.dart';
import 'package:ludo_assignment/components/spot_manager.dart';
import 'package:ludo_assignment/provider/ludo_provider.dart';
import 'package:ludo_assignment/views/ludo/ludo.dart';
import 'package:provider/provider.dart';
import 'dart:math' as math;

class Token extends PositionComponent with TapCallbacks, HasGameReference<Ludo> {
  final String tokenId;
  final int tokenIndex;
  final bool isMe;
  final String playerId;
  
  Color topColor;
  Color sideColor;
  
  int _currentLogicalPosition = 0;
  bool _isMoving = false;
  bool _isHighlighted = false;

  Token({
    required this.tokenId, 
    required this.tokenIndex, 
    required this.isMe,
    required this.playerId,
    required this.topColor,
    required this.sideColor,
    required Vector2 position,
    required Vector2 size,
  }) : super(position: position, size: size, anchor: Anchor.center);

  @override
  void onMount() {
    super.onMount();
    Future.delayed(Duration(milliseconds: 100), () {
      _moveToPosition(0, animate: false);
    });
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    final radius = size.x / 2.5;
    final centerX = size.x / 2;
    final centerY = size.y / 2;
    
    // 1. Draw Shadow (bottom)
    final shadowPath = Path();
    shadowPath.addOval(Rect.fromCircle(
      center: Offset(centerX, centerY + radius * 0.3),
      radius: radius * 0.8,
    ));
    canvas.drawPath(
      shadowPath,
      Paint()
        ..color = Colors.black.withOpacity(0.3)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4),
    );
    
    // 2. Draw Pin Base (teardrop shape)
    final pinPath = Path();
    
    // Top circle
    pinPath.addOval(Rect.fromCircle(
      center: Offset(centerX, centerY - radius * 0.3),
      radius: radius,
    ));
    
    // Bottom point
    pinPath.moveTo(centerX - radius * 0.7, centerY + radius * 0.3);
    pinPath.quadraticBezierTo(
      centerX, centerY + radius * 1.5,  // Control point
      centerX + radius * 0.7, centerY + radius * 0.3,  // End point
    );
    pinPath.close();
    
    // Draw outer border
    canvas.drawPath(
      pinPath,
      Paint()
        ..color = sideColor
        ..style = PaintingStyle.fill,
    );
    
    // 3. Draw inner circle (main color)
    canvas.drawCircle(
      Offset(centerX, centerY - radius * 0.3),
      radius * 0.85,
      Paint()..color = topColor,
    );
    
    // 4. Draw inner white circle
    canvas.drawCircle(
      Offset(centerX, centerY - radius * 0.3),
      radius * 0.4,
      Paint()..color = Colors.white.withOpacity(0.8),
    );
    
    // 5. Draw glossy effect
    final glossPath = Path();
    glossPath.addOval(Rect.fromCircle(
      center: Offset(centerX - radius * 0.2, centerY - radius * 0.5),
      radius: radius * 0.3,
    ));
    canvas.drawPath(
      glossPath,
      Paint()
        ..color = Colors.white.withOpacity(0.3)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2),
    );
    
    // 6. Draw border
    canvas.drawCircle(
      Offset(centerX, centerY - radius * 0.3),
      radius * 0.85,
      Paint()
        ..color = Colors.black.withOpacity(0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    
    // 7. Highlight effect if selectable
    if (_isHighlighted) {
      canvas.drawCircle(
        Offset(centerX, centerY - radius * 0.3),
        radius * 1.1,
        Paint()
          ..color = Colors.yellow.withOpacity(0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if(!isMe || _isMoving) return;

    final provider = Provider.of<LudoProvider>(game.context, listen: false);
    
    if(provider.isMyTurn && provider.isDiceRolled) {
      int currentPos = provider.myTokens[tokenIndex];
      int diceValue = provider.diceValue;
      
      if (currentPos == 0 && diceValue != 6) {
        print('❌ Need 6 to start');
        return;
      }
      
      if (currentPos > 0 && currentPos + diceValue > 57) {
        print('❌ Exact number needed');
        return;
      }
      
      provider.moveToken(tokenIndex);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (_isMoving) return;
    
    final provider = Provider.of<LudoProvider>(game.context, listen: false);
    
    int logicalPos = isMe 
        ? provider.myTokens[tokenIndex] 
        : provider.oppTokens[tokenIndex];

    if (logicalPos != _currentLogicalPosition) {
      _moveToPosition(logicalPos, animate: true);
    }
    
    // Update highlight state
    _isHighlighted = isMe && 
                     provider.isMyTurn && 
                     provider.isDiceRolled && 
                     provider.canTokenMove(tokenIndex);
  }

  void _moveToPosition(int logicalPos, {bool animate = true}) {
    String targetSpotId = _getSpotIdForPosition(logicalPos);
    
    if (targetSpotId.isEmpty) return;
    
    Vector2? targetPos = SpotManager().getSpotPosition(targetSpotId);
    
    if (targetPos == null) return;
    
    _currentLogicalPosition = logicalPos;
    
    if (animate && logicalPos > 0) {
      _animateToPosition(targetPos);
    } else {
      position = targetPos;
    }
  }

  String _getSpotIdForPosition(int logicalPos) {
    if (logicalPos == 0) {
      String colorCode = playerId == 'player1' ? 'BT' : 'RT';
      return '$colorCode${tokenIndex + 1}';
    } else if (logicalPos >= 57) {
      return playerId == 'player1' ? 'BF' : 'RF';
    } else {
      List<String> path = GameState().getTokenPath(playerId);
      int pathIndex = logicalPos - 1;
      
      if (pathIndex >= 0 && pathIndex < path.length) {
        return path[pathIndex];
      }
    }
    
    return '';
  }

  void _animateToPosition(Vector2 targetPos) {
    _isMoving = true;
    
    double distance = position.distanceTo(targetPos);
    double duration = (distance / 500).clamp(0.2, 0.5);
    
    // Bounce effect
    add(
      MoveEffect.to(
        targetPos,
        EffectController(
          duration: duration,
          curve: Curves.easeInOutCubic,
        ),
        onComplete: () => _isMoving = false,
      ),
    );
    
    // Jump effect
    add(
      SequenceEffect([
        ScaleEffect.to(
          Vector2.all(1.3),
          EffectController(duration: duration / 3),
        ),
        ScaleEffect.to(
          Vector2.all(0.9),
          EffectController(duration: duration / 3),
        ),
        ScaleEffect.to(
          Vector2.all(1.0),
          EffectController(duration: duration / 3),
        ),
      ]),
    );
  }
}