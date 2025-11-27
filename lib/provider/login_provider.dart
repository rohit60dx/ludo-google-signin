import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ludo_assignment/constants/app_routes.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/provider/base_provider.dart';
import 'package:ludo_assignment/services/navigation_service.dart';

class LoginProvider extends BaseProvider {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ============= GUEST LOGIN =============
  Future<void> loginAsGuest() async {
    setState(ViewState.Busy);
    try {
      final guestId = "guest_${DateTime.now().millisecondsSinceEpoch}";

      await SharedPrefs.prefs?.setBool(SharedPrefs.isLogin, true);
      await SharedPrefs.prefs?.setString(SharedPrefs.loginType, "guest");
      await SharedPrefs.prefs?.setString(SharedPrefs.userId, guestId);
      await SharedPrefs.prefs?.setString(SharedPrefs.userName, "Guest Player");

      await _firestore.collection('users').doc(guestId).set({
        'uid': guestId,
        'name': 'Guest Player',
        'email': 'guest@example.com',
        'loginType': 'guest',
        'coins': 500, 
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      NavigationService.navigateAndRemoveUntil(AppRoutes.challengeScreen);
    } catch (e) {
      print("Guest Login Error: $e");
    } finally {
      setState(ViewState.Idle);
    }
  }

  // ============= GOOGLE LOGIN =============
  Future<void> loginWithGoogle() async {
    setState(ViewState.Busy);

await _googleSignIn.initialize(
    serverClientId: "1081095911354-30vbrgbn905hbbft82kbalhpihmgv5a2.apps.googleusercontent.com", 
  );

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();

      if (googleUser == null) {
        setState(ViewState.Idle);
        return; 
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
      
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      final User? user = userCredential.user;

      if (user != null) {
        await SharedPrefs.prefs?.setBool(SharedPrefs.isLogin, true);
        await SharedPrefs.prefs?.setString(SharedPrefs.loginType, "google");
        await SharedPrefs.prefs?.setString(SharedPrefs.userId, user.uid);
        await SharedPrefs.prefs?.setString(
          SharedPrefs.userEmail,
          user.email ?? "",
        );
        await SharedPrefs.prefs?.setString(
          SharedPrefs.userName,
          user.displayName ?? "User",
        );
        await SharedPrefs.prefs?.setString(
          SharedPrefs.profilePicture,
          user.photoURL ?? "",
        );

        final userRef = _firestore.collection('users').doc(user.uid);
        final doc = await userRef.get();

        if (!doc.exists) {
          await userRef.set({
            'uid': user.uid,
            'name': user.displayName ?? "User",
            'email': user.email ?? "",
            'photoUrl': user.photoURL,
            'loginType': 'google',
            'coins': 1000, 
            'createdAt': FieldValue.serverTimestamp(),
          });
        } else {
          await userRef.update({'lastLogin': FieldValue.serverTimestamp()});
        }

        NavigationService.navigateAndRemoveUntil(AppRoutes.challengeScreen);
      }
    } catch (e) {
      debugPrint("Google Sign-In Error: $e");
    } finally {
      setState(ViewState.Idle);
    }
  }

  // ============= LOGOUT =============
  Future<void> logout() async {
    await SharedPrefs.prefs?.setBool(SharedPrefs.isLogin, false);
    await SharedPrefs.prefs?.clear(); 

    await _auth.signOut();
    await _googleSignIn.disconnect();
  }
}