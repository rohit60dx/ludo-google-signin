import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
 
  static const String authToken = "authToken";
  static const String isLogin = "isLogin";
  static const String loginType = "loginType";
  static const String userEmail = "userEmail";
  static const String userName = "userName";
  static const String profilePicture = "profilePicture";
  static const String userId = "userId";



  
  static SharedPreferences? prefs;

  static void removeKeys() {
    prefs!.remove(authToken);
    prefs!.remove(isLogin);
  }
}
