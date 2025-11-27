import 'package:intl/intl.dart';

class CommonTimeHelper {
  /// Parses any valid date/time string a nd returns a formatted date like: Apr 18, 2025
  static String formatDate(String rawDateTime) {
    try {
      // Parse ISO or common date strings
      DateTime parsedDate = DateTime.parse(rawDateTime);
      return DateFormat('MMM dd, yyyy').format(parsedDate);
    } catch (e) {
      // Optionally handle log or default return
      return '-';
    }
  }


static String formatDateWithTime(String rawDateTime) {
  try {
    DateTime parsedDate = DateTime.parse(rawDateTime);
    // Format: Apr 21, 2025, 1:04 PM
    return DateFormat('MMM dd, yyyy, h:mm a').format(parsedDate);
  } catch (e) {
    // fallback or log error
    return '-';
  }
}




  /// Returns formatted time like: 05:50 PM
  static String formatTime(String rawDateTime) {
    try {
      DateTime parsedDate = DateTime.parse(rawDateTime);
      return DateFormat('hh:mm a').format(parsedDate);
    } catch (e) {
      return '-';
    }
  }

  /// Returns full readable date time: Apr 18, 2025 - 05:50 PM
  static String formatFull(String rawDateTime) {
    try {
      DateTime parsedDate = DateTime.parse(rawDateTime);
      return DateFormat('MMM dd, yyyy - hh:mm a').format(parsedDate);
    } catch (e) {
      return '-';
    }
  }

  /// Returns time ago: "2 days ago", "Just now", etc.
  static String timeAgo(String rawDateTime) {
    try {
      DateTime date = DateTime.parse(rawDateTime);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inSeconds < 60) return "Just now";
      if (difference.inMinutes < 60) return "${difference.inMinutes} min ago";
      if (difference.inHours < 24) return "${difference.inHours} hrs ago";
      if (difference.inDays < 7) return "${difference.inDays} days ago";
      if (difference.inDays < 30) return "${(difference.inDays / 7).floor()} weeks ago";
      if (difference.inDays < 365) return "${(difference.inDays / 30).floor()} months ago";

      return "${(difference.inDays / 365).floor()} years ago";
    } catch (e) {
      return '-';
    }
  }
}
