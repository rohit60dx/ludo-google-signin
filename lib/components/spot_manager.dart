import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'spot.dart';
import 'home_spot.dart';


class SpotManager {
  static final SpotManager _instance = SpotManager._internal();
  
  final Map<String, Spot> _spotMap = {};
  
  final Map<String, HomeSpot> _homeSpotMap = {};

  SpotManager._internal();

  factory SpotManager() {
    return _instance;
  }

  void addSpot(Spot spot) {
    _spotMap[spot.uniqueId] = spot;
  }

  void addHomeSpot(HomeSpot homeSpot) {
    _homeSpotMap[homeSpot.uniqueId] = homeSpot;
    debugPrint('✅ Registered HomeSpot: ${homeSpot.uniqueId}');
  }

  Spot? getSpotById(String spotId) {
    return _spotMap[spotId];
  }
  
  HomeSpot? getHomeSpotById(String spotId) {
    return _homeSpotMap[spotId];
  }

  Vector2? getSpotPosition(String spotId) {
    final spot = getSpotById(spotId);
    if (spot != null) {
      return spot.getCenterPosition();
    }
    
    final homeSpot = getHomeSpotById(spotId);
    if (homeSpot != null) {
      return homeSpot.getCenterPosition();
    }
    
    debugPrint('❌ Spot not found: $spotId');
    return null;
  }
  
  void clear() {
    _spotMap.clear();
    _homeSpotMap.clear();
    debugPrint('🧹 SpotManager cleared');
  }
  
  /// Debug: debugPrint all registered spots
  void debugdebugPrintSpots() {
    debugPrint('Total Path Spots: ${_spotMap.length}');
    debugPrint('Total Home Spots: ${_homeSpotMap.length}');
    debugPrint('Path Spots: ${_spotMap.keys.join(", ")}');
    debugPrint('Home Spots: ${_homeSpotMap.keys.join(", ")}');
  }
}