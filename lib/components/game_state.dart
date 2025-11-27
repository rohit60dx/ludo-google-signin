import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class GameState {
  static final GameState _instance = GameState._();
  factory GameState() => _instance;
  GameState._();

  Component? ludoBoard;
  
  // ✅ Colors ko static const banaya taaki ye kabhi NULL na ho sakein
  static const Color redColor = Color(0xffFF5B5B);
  static const Color greenColor = Color(0xFF41B06E);
  static const Color blueColor = Color(0xFF0D92F4);
  static const Color yellowColor = Color(0xFFFFD966);

  // Getters for backward compatibility
  Color get red => redColor;
  Color get green => greenColor;
  Color get blue => blueColor;
  Color get yellow => yellowColor;

  static const blueTokenPath = [
    'B04', 'B03', 'B02', 'B01', 'B00', 'R52', 'R42', 'R32', 'R22', 'R12', 
    'R02', 'R01', 'R00', 'R10', 'R20', 'R30', 'R40', 'R50', 'G05', 'G04', 
    'G03', 'G02', 'G01', 'G00', 'G10', 'G20', 'G21', 'G22', 'G23', 'G24', 
    'G25', 'Y00', 'Y10', 'Y20', 'Y30', 'Y40', 'Y50', 'Y51', 'Y52', 'Y42', 
    'Y32', 'Y22', 'Y12', 'Y02', 'B20', 'B21', 'B22', 'B23', 'B24', 'B25', 
    'B15', 'B14', 'B13', 'B12', 'B11', 'B10', 'BF'
  ];

  static const redTokenPath = [
    'R10', 'R20', 'R30', 'R40', 'R50', 'G05', 'G04', 'G03', 'G02', 'G01', 
    'G00', 'G10', 'G20', 'G21', 'G22', 'G23', 'G24', 'G25', 'Y00', 'Y10', 
    'Y20', 'Y30', 'Y40', 'Y50', 'Y51', 'Y52', 'Y42', 'Y32', 'Y22', 'Y12', 
    'Y02', 'B20', 'B21', 'B22', 'B23', 'B24', 'B25', 'B15', 'B05', 'B04', 
    'B03', 'B02', 'B01', 'B00', 'R52', 'R42', 'R32', 'R22', 'R12', 'R02', 
    'R01', 'R11', 'R21', 'R31', 'R41', 'R51', 'RF'
  ];

  List<String> getTokenPath(String playerId) {
    if (playerId == 'player1' || playerId == 'BP') return blueTokenPath;
    if (playerId == 'player2' || playerId == 'RP') return redTokenPath;
    return [];
  }
}