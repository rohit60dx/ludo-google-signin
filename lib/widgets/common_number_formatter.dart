class CommonNumberFormatter {
  /// Formats number as per:
  /// - If 100 or more, returns "99+"
  /// - If single digit (1–9), adds leading zero (e.g., "01")
  /// - Otherwise returns the number as-is
  static String format(String numberString) {
    try {
      final number = int.parse(numberString);

      if (number >= 100) {
        return "99+";
      } else if (number < 10) {
        return number.toString().padLeft(2, '0'); // e.g., "01"
      } else {
        return number.toString();
      }
    } catch (e) {
      // Return original if parsing fails
      return numberString;
    }
  }

  static String twoDigitFormat(String numberString) {
    try {
      final number = int.parse(numberString);

      if (number < 10) {
        return "0$number"; // e.g., "01"
      } else {
        return number.toString();
      }
    } catch (e) {
      // Return original if parsing fails
      return numberString;
    }
  }
}
