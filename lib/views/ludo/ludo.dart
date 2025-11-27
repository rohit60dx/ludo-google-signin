import 'dart:async';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/ludo_provider.dart';
import 'ludo_board.dart';
import '../../components/token.dart';
import '../../components/game_state.dart'; 

class Ludo extends FlameGame {
  final BuildContext context;
  late LudoProvider provider;
  
  Ludo(this.context);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    provider = Provider.of<LudoProvider>(context, listen: false);
    
    camera = CameraComponent.withFixedResolution(
      width: size.x,
      height: size.y,
    );
    camera.viewfinder.anchor = Anchor.topLeft;

    double boardSize = size.x < size.y ? size.x : size.y;
    
    var board = LudoBoard(
      width: boardSize,
      height: boardSize,
    );
    board.position = Vector2(0, 0);
    world.add(board);
    
    GameState().ludoBoard = board;

    await Future.delayed(const Duration(milliseconds: 200));
    _initializeTokens(boardSize);
  }

  void _initializeTokens(double boardSize) {
    double unit = boardSize / 15.0;
    
    // Start Positions
    List<Vector2> blueBasePos = [
      Vector2(unit * 2.5, unit * 11.5), Vector2(unit * 3.5, unit * 11.5),
      Vector2(unit * 2.5, unit * 12.5), Vector2(unit * 3.5, unit * 12.5),
    ];

    List<Vector2> redBasePos = [
      Vector2(unit * 2.5, unit * 2.5), Vector2(unit * 3.5, unit * 2.5),
      Vector2(unit * 2.5, unit * 3.5), Vector2(unit * 3.5, unit * 3.5),
    ];

    // Add Blue Tokens (Player 1)
    for(int i=0; i<4; i++) {
      world.add(Token(
        tokenId: 'B$i', 
        tokenIndex: i, 
        isMe: true,
        playerId: 'player1',
        topColor: const Color(0xFF77CDFF),
        sideColor: const Color(0xFF0D92F4),
        position: blueBasePos[i],
        size: Vector2(unit * 0.8, unit * 0.8),
      ));
    }

    // Add Red Tokens (Player 2)
    for(int i=0; i<4; i++) {
      world.add(Token(
        tokenId: 'R$i', 
        tokenIndex: i, 
        isMe: false,
        playerId: 'player2',
        topColor: const Color(0xffFF5B5B),
        sideColor: const Color(0xff780000),
        position: redBasePos[i],
        size: Vector2(unit * 0.8, unit * 0.8),
      ));
    }
  }
}