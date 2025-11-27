import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/provider/base_provider.dart';
import 'package:ludo_assignment/services/navigation_service.dart';
import 'package:ludo_assignment/views/connet_players/connect_players_screen.dart';
import 'package:ludo_assignment/views/connet_players/show_opponent_screen.dart';

class ChallangeProvider extends BaseProvider {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  DocumentReference? _myQueueRef;
  StreamSubscription? _queueSubscription;

  Future<void> findLivePlayer(int entryFee, BuildContext context) async {
    setState(ViewState.Busy);

    try {
      String? myId = SharedPrefs.prefs?.getString(SharedPrefs.userId);
      String? myName = SharedPrefs.prefs?.getString(SharedPrefs.userName);
      String? myImage = SharedPrefs.prefs?.getString(
        SharedPrefs.profilePicture,
      );

      if (myId == null) return;

      bool matchedInstant = false;

      await _firestore.runTransaction((transaction) async {
        QuerySnapshot queueSnapshot = await _firestore
            .collection('matchmaking_queue')
            .where('entryFee', isEqualTo: entryFee)
            .where('status', isEqualTo: 'waiting')
            .orderBy('createdAt')
            .limit(1)
            .get();

        var opponents = queueSnapshot.docs
            .where((doc) => doc.id != myId)
            .toList();

        if (opponents.isNotEmpty) {
          DocumentSnapshot opponentDoc = opponents.first;
          String opponentId = opponentDoc.id;

          String gameRoomId = "${opponentId}_$myId";

          transaction.update(opponentDoc.reference, {
            'status': 'matched',
            'matchedBy': myId,
            'matchedName': myName,
            'matchedImage': myImage,
            'gameRoomId': gameRoomId,
          });

          matchedInstant = true;

          DocumentReference gameRef = _firestore
              .collection('game_rooms')
              .doc(gameRoomId);
          transaction.set(gameRef, {
            'players': [opponentId, myId],
            'status': 'starting',
            'createdAt': FieldValue.serverTimestamp(),
            'player1': opponentDoc.data(),
            'player2': {'uid': myId, 'name': myName, 'image': myImage},
          });

          Map<String, dynamic> opponentData =
              opponentDoc.data() as Map<String, dynamic>;
          _navigateToVsScreen(opponentData, gameRoomId);
        } else {
          DocumentReference myRef = _firestore
              .collection('matchmaking_queue')
              .doc(myId);
          _myQueueRef = myRef;

          transaction.set(myRef, {
            'uid': myId,
            'name': myName,
            'image': myImage,
            'entryFee': entryFee,
            'status': 'waiting',
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      });

      if (!matchedInstant) {
        NavigationService.navigateTo(
          AppRoutes.connectPlayersScreen,
          arguments: ConnectPlayersScreen(entryFee: entryFee),
        );
        _listenForMatch(myId);
      }
    } catch (e) {
      debugPrint("Error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(ViewState.Idle);
    }
  }

  void _listenForMatch(String myId) {
    _queueSubscription = _firestore
        .collection('matchmaking_queue')
        .doc(myId)
        .snapshots()
        .listen((snapshot) {
          if (snapshot.exists) {
            var data = snapshot.data();
            if (data != null && data['status'] == 'matched') {
              String gameRoomId = data['gameRoomId'];

              Map<String, dynamic> opponentData = {
                'name': data['matchedName'],
                'image': data['matchedImage'],
                'uid': data['matchedBy'],
              };

              _queueSubscription?.cancel();
              _myQueueRef?.delete();

              _navigateToVsScreen(opponentData, gameRoomId);
            }
          }
        });
  }

  void _navigateToVsScreen(
    Map<String, dynamic> opponentData,
    String gameRoomId,
  ) {
    NavigationService.navigateAndRemoveUntil(
      AppRoutes.showOpponentScreen,
      arguments: ShowOppanentScreen(
        arguments: {'opponent': opponentData, 'gameRoomId': gameRoomId},
      ),
    );
  }

  Future<void> cancelSearch() async {
    if (_myQueueRef != null) {
      await _myQueueRef!.delete();
      _myQueueRef = null;
    }
    _queueSubscription?.cancel();
  }
}
