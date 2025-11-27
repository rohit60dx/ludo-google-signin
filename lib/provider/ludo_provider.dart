import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';

/// LudoProvider - Manages game state and Firebase synchronization
/// Handles dice rolls, token movements, turn management, and token captures
class LudoProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? gameRoomId;
  String? myId;
  String? player1Id;
  String? player2Id;
  bool isMyTurn = false;
  int diceValue = 1;
  bool isDiceRolled = false;
  
  // Token positions: 0 = Base, 1-56 = Path, 57 = Home
  List<int> myTokens = [0, 0, 0, 0]; 
  List<int> oppTokens = [0, 0, 0, 0];

  /// Initialize game and start listening to Firebase changes
  Future<void> initGame(String roomId, String userId) async {
    gameRoomId = roomId;
    myId = userId;
    
    print('🎮 Initializing game: Room=$roomId, User=$userId');
    
    // Get initial game state
    var doc = await _firestore.collection('games').doc(gameRoomId).get();
    if (doc.exists) {
      var data = doc.data() as Map<String, dynamic>;
      player1Id = data['player1Id'] ?? '';
      player2Id = data['player2Id'] ?? '';
      _updateLocalState(data);
    } else {
      print('❌ Game room not found');
    }
    
    notifyListeners();
    
    // Listen to real-time changes
    _firestore.collection('games').doc(gameRoomId).snapshots().listen((snapshot) {
      if (snapshot.exists) {
        _updateLocalState(snapshot.data() as Map<String, dynamic>);
      }
    });
  }

  /// Update local state from Firebase data
  void _updateLocalState(Map<String, dynamic> data) {
    String currentTurn = data['currentTurn'] ?? 'player1';
    player1Id = data['player1Id'] ?? player1Id ?? '';
    player2Id = data['player2Id'] ?? player2Id ?? '';
    
    // Determine if I'm player1 or player2
    bool amIPlayer1 = (myId == player1Id);

    if (amIPlayer1) {
      isMyTurn = currentTurn == 'player1';
      myTokens = List<int>.from(data['player1Tokens'] ?? [0,0,0,0]);
      oppTokens = List<int>.from(data['player2Tokens'] ?? [0,0,0,0]);
    } else {
      isMyTurn = currentTurn == 'player2';
      myTokens = List<int>.from(data['player2Tokens'] ?? [0,0,0,0]);
      oppTokens = List<int>.from(data['player1Tokens'] ?? [0,0,0,0]);
    }

    diceValue = data['diceValue'] ?? 1;
    isDiceRolled = data['isDiceRolled'] ?? false;
    
    // Debug logs
    print('━━━━━━━━━━━━━━━━━━━━━━');
    print('🎲 Turn: ${isMyTurn ? "MY TURN" : "OPPONENT TURN"}');
    print('🎲 Dice: $diceValue (Rolled: $isDiceRolled)');
    print('📍 My Tokens: $myTokens');
    print('📍 Opp Tokens: $oppTokens');
    print('━━━━━━━━━━━━━━━━━━━━━━');
    
    notifyListeners();
  }

  /// Roll the dice (only if it's my turn and dice not already rolled)
  Future<void> rollDice() async {
    if (!isMyTurn || isDiceRolled || gameRoomId == null) {
      print('❌ Cannot roll: Turn=$isMyTurn, Already Rolled=$isDiceRolled');
      return;
    }

    int newDice = Random().nextInt(6) + 1;
    print('🎲 Rolling dice: $newDice');
    
    await _firestore.collection('games').doc(gameRoomId).update({
      'diceValue': newDice,
      'isDiceRolled': true,
    });
  }

  /// Move a token (with validation, capture logic, and turn management)
  Future<void> moveToken(int tokenIndex) async {
    if (!isMyTurn || !isDiceRolled || gameRoomId == null) {
      print('❌ Cannot move: Turn=$isMyTurn, Rolled=$isDiceRolled');
      return;
    }

    int currentPos = myTokens[tokenIndex];
    int newPos = currentPos;

    // Rule: Need 6 to start from base
    if (currentPos == 0) {
      if (diceValue == 6) {
        newPos = 1;
        print('🚀 Token $tokenIndex starting from base!');
      } else {
        print('❌ Token $tokenIndex: Need 6 to start from base');
        return;
      }
    } else {
      newPos = currentPos + diceValue;
      if (newPos > 57) {
        print('❌ Token $tokenIndex: Cannot move beyond home (need exact number)');
        return;
      }
    }

    print('🎯 Moving token $tokenIndex: $currentPos -> $newPos');

    List<int> newMyTokens = List.from(myTokens);
    newMyTokens[tokenIndex] = newPos;

    // Fetch current game state to determine player roles
    var doc = await _firestore.collection('games').doc(gameRoomId).get();
    String p1Id = doc.data()?['player1Id'] ?? '';
    bool amIPlayer1 = (myId == p1Id);

    // ✅ TOKEN CAPTURE LOGIC
    List<int> newOppTokens = List.from(oppTokens);
    bool capturedToken = false;
    
    if (newPos > 0 && newPos < 57) {
      // Check if any opponent token is on this position
      for (int i = 0; i < oppTokens.length; i++) {
        if (oppTokens[i] == newPos) {
          // Capture! Send opponent token back to base
          newOppTokens[i] = 0;
          capturedToken = true;
          print('💥 CAPTURED! Opponent token $i sent back to base');
        }
      }
    }

    // ✅ TURN CHANGE LOGIC
    String nextTurn;
    if (diceValue == 6 || newPos == 57 || capturedToken) {
      // Extra turn on: rolling 6, reaching home, or capturing
      nextTurn = amIPlayer1 ? 'player1' : 'player2';
      print('🎉 Extra turn! (Dice=6 or Reached Home or Captured)');
    } else {
      // Normal turn change
      nextTurn = amIPlayer1 ? 'player2' : 'player1';
      print('🔄 Turn changed to opponent');
    }

    // Prepare Firebase update
    Map<String, dynamic> updateData = {
      'diceValue': 1, // Reset dice
      'isDiceRolled': false,
      'currentTurn': nextTurn,
    };

    // Update tokens based on who I am
    if (amIPlayer1) {
      updateData['player1Tokens'] = newMyTokens;
      if (capturedToken) {
        updateData['player2Tokens'] = newOppTokens;
      }
    } else {
      updateData['player2Tokens'] = newMyTokens;
      if (capturedToken) {
        updateData['player1Tokens'] = newOppTokens;
      }
    }

    // Update Firebase
    await _firestore.collection('games').doc(gameRoomId).update(updateData);
    print('✅ Firebase updated successfully');
  }
  
  /// Check if any of my tokens can move with current dice value
  bool canAnyTokenMove() {
    for (int i = 0; i < myTokens.length; i++) {
      if (canTokenMove(i)) return true;
    }
    return false;
  }
  
  /// Check if a specific token can move
  bool canTokenMove(int tokenIndex) {
    int currentPos = myTokens[tokenIndex];
    
    // At base - need 6
    if (currentPos == 0) {
      return diceValue == 6;
    }
    
    // On path - check if move is valid
    int newPos = currentPos + diceValue;
    return newPos <= 57;
  }

  /// Check if game is won
  bool hasWon() {
    return myTokens.every((pos) => pos == 57);
  }

  /// Reset game state
  void resetGame() {
    myTokens = [0, 0, 0, 0];
    oppTokens = [0, 0, 0, 0];
    diceValue = 1;
    isDiceRolled = false;
    notifyListeners();
  }
}