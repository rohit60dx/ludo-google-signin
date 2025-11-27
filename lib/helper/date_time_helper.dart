class DateTimeHelper {
  static String formatDobDate(DateTime date) {
    // Define a mapping of month names
    const List<String> months = [
      '', // Index 0 is unused
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    // Extract day, month, and year from the DateTime object
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month];
    final year = date.year;

    // Format the date string
    return '$day $month $year';
  }

  static String formatDateTimeInEducation(DateTime dateTime) {
    String month;
    switch (dateTime.month) {
      case 1:
        month = 'Jan';
        break;
      case 2:
        month = 'Feb';
        break;
      case 3:
        month = 'Mar';
        break;
      case 4:
        month = 'Apr';
        break;
      case 5:
        month = 'May';
        break;
      case 6:
        month = 'Jun';
        break;
      case 7:
        month = 'Jul';
        break;
      case 8:
        month = 'Aug';
        break;
      case 9:
        month = 'Sep';
        break;
      case 10:
        month = 'Oct';
        break;
      case 11:
        month = 'Nov';
        break;
      case 12:
        month = 'Dec';
        break;
      default:
        month = '';
        break;
    }
    return '$month ${dateTime.year}';
  }

  static String calculateDateDifference(DateTime startDate, DateTime endDate) {
    Duration difference = endDate.difference(startDate);

    if (difference.inDays < 7) {
      return '${difference.inDays} days';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()} weeks';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()} months';
    } else {
      return '${(difference.inDays / 365).floor()} years';
    }
  }
}
