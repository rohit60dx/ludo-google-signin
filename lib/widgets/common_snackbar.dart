// dialog_helper.dart (Updated & 100% Working)

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

class DialogHelper {
  // Yeh GlobalKey MaterialApp mein lagana hai
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  DialogHelper._();

  // Success
  static void success(String message) => _show(message, Colors.green, Icons.check_circle);

  // Error
  static void error(String message) => _show(message, Colors.red, Icons.error);

  // Warning
  static void warning(String message) => _show(message, Colors.orange, Icons.warning);

  // Info
  static void info(String message) => _show(message, const Color(0xFF6366F1), Icons.info);

  // Custom
  static void show(String message, {Color bgColor = Colors.black87, IconData icon = Icons.info}) {
    _show(message, bgColor, icon);
  }

  // MAIN FIX YEH HAI ↓↓↓
  static void _show(String message, Color bgColor, IconData icon) {
    if (navigatorKey.currentContext == null) return; // safety

    Flushbar(
      messageText: Row(
        children: [
          Icon(icon, color: Colors.redAccent, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Color(0xFFF75555), fontSize: 15, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
      backgroundColor: Color(0xFFFFF1F3),
      flushbarPosition: FlushbarPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: BorderRadius.circular(12),
      duration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 400),
      isDismissible: true,
    )..show(navigatorKey.currentContext!); // ← YEH SAHI TARIKA HAI
  }
}