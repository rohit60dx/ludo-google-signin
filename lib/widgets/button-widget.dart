import 'package:flutter/material.dart';

Widget normalButton({
  required String title,
  required VoidCallback onPressed,
  double height = 56,                   // standard height
  double borderRadius = 16,             // modern rounded
  Color backgroundColor = const Color(0xFF6366F1), // default indigo
  Color textColor = Colors.white,
  double fontSize = 16,
  FontWeight fontWeight = FontWeight.w600,
  bool isLoading = false,               // optional loading state
  Widget? prefixIcon,
}) {
  return SizedBox(
    height: height,
    width: double.infinity, // full width (ya jo chahiye wo do)
    child: ElevatedButton(
      onPressed: isLoading ? null : onPressed, // disable when loading
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: isLoading
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.5,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (prefixIcon != null) ...[
                  prefixIcon,
                  const SizedBox(width: 10),
                ],
                Text(
                  title,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
    ),
  );
}