import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<Object?> navigateTo(String routeName, {Object? arguments}) async {
    return navigatorKey.currentState?.pushNamed(routeName, arguments: arguments);
  }

  static void navigateReplacementTo(String routeName, {Object? arguments}) {
    navigatorKey.currentState?.pushReplacementNamed(routeName, arguments: arguments);
  }

  static void navigateAndRemoveUntil(String routeName, {Object? arguments}) {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(routeName, (route) => false, arguments: arguments);
  }

  

  static void popUntil({String? routeName}) {
    if (routeName == null) {
      navigatorKey.currentState?.popUntil((route) => route.isFirst);
    } else {
      navigatorKey.currentState?.popUntil((route) => route.settings.name == routeName);
    }
  }

  static void goBack({Object? data}) {
    navigatorKey.currentState?.pop(data);
  }

  static void goBack2() {
    navigatorKey.currentState
      ?..pop()
      ..pop();
  }
}
