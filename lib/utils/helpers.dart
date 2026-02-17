// File: lib/utils/helpers.dart

import 'package:intl/intl.dart';

/// Helper functions for common operations
class AppHelpers {
  /// Format currency with $ symbol
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '$symbol${formatter.format(amount)}';
  }

  /// Format number with commas
  static String formatNumber(int number) {
    final formatter = NumberFormat('#,##0', 'en_US');
    return formatter.format(number);
  }

  /// Format date as "dd MMM yyyy"
  static String formatDate(DateTime date) {
    final formatter = DateFormat('dd MMM yyyy');
    return formatter.format(date);
  }

  /// Format date and time as "dd MMM yyyy, HH:mm"
  static String formatDateTime(DateTime dateTime) {
    final formatter = DateFormat('dd MMM yyyy, HH:mm');
    return formatter.format(dateTime);
  }

  /// Format time as "HH:mm"
  static String formatTime(DateTime dateTime) {
    final formatter = DateFormat('HH:mm');
    return formatter.format(dateTime);
  }

  /// Get relative time string (e.g., "2 hours ago")
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()} weeks ago';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else {
      return '${(difference.inDays / 365).floor()} years ago';
    }
  }

  /// Check if string contains email
  static bool isEmail(String? text) {
    if (text == null || text.isEmpty) return false;
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(text);
  }

  /// Check if string is URL
  static bool isUrl(String? text) {
    if (text == null || text.isEmpty) return false;
    return Uri.tryParse(text) != null;
  }

  /// Capitalize first letter of string
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Capitalize each word in string
  static String capitalizeWords(String text) {
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Check if string is numeric
  static bool isNumeric(String? text) {
    if (text == null || text.isEmpty) return false;
    return double.tryParse(text) != null;
  }

  /// Remove whitespace from string
  static String removeWhitespace(String text) {
    return text.replaceAll(RegExp(r'\s+'), '');
  }

  /// Truncate string to max length with ellipsis
  static String truncate(String text, {int maxLength = 20}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength - 3)}...';
  }

  /// Reverse string
  static String reverse(String text) {
    return text.split('').reversed.join();
  }

  /// Check if string is palindrome
  static bool isPalindrome(String text) {
    final cleaned = text.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
    return cleaned == reverse(cleaned);
  }

  /// Get initials from name
  static String getInitials(String fullName) {
    final names = fullName.split(' ');
    if (names.isEmpty) return '';
    if (names.length == 1) {
      return names[0][0].toUpperCase();
    }
    return (names[0][0] + names.last[0]).toUpperCase();
  }

  /// Format phone number to (XXX) XXX-XXXX format
  static String formatPhoneNumber(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.length < 10) return phoneNumber;
    return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6, 10)}';
  }

  /// Check if password is strong
  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[a-z]'))) return false;
    if (!password.contains(RegExp(r'[A-Z]'))) return false;
    if (!password.contains(RegExp(r'\d'))) return false;
    if (!password.contains(RegExp(r'[@$!%*?&]'))) return false;
    return true;
  }

  /// Get password strength indicator (0-4)
  static int getPasswordStrength(String password) {
    int strength = 0;
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[a-z]'))) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'\d'))) strength++;
    if (password.contains(RegExp(r'[@$!%*?&]'))) strength++;
    return strength > 4 ? 4 : strength;
  }

  /// Check if year is leap year
  static bool isLeapYear(int year) {
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
  }

  /// Calculate age from birth date
  static int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  /// Get day of week name
  static String getDayOfWeekName(int weekday) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return days[weekday - 1];
  }

  /// Get month name
  static String getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  /// Check if two dates are on same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// Get number of days between two dates
  static int daysBetween(DateTime date1, DateTime date2) {
    return date2.difference(date1).inDays;
  }

  /// Convert bytes to human readable format
  static String formatBytes(int bytes) {
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    int filesize = bytes;
    int suffixIndex = 0;
    while (filesize > 1024 && suffixIndex < suffixes.length - 1) {
      filesize ~/= 1024;
      suffixIndex++;
    }
    return '${filesize.toStringAsFixed(2)} ${suffixes[suffixIndex]}';
  }

  /// Generate random string of given length
  static String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = chars.split('')..shuffle();
    return random.take(length).join();
  }

  /// Get unique elements from list
  static List<T> getUniqueElements<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Check if list is empty or null
  static bool isEmptyOrNull<T>(List<T>? list) {
    return list == null || list.isEmpty;
  }

  /// Check if string is empty or null
  static bool isEmptyString(String? text) {
    return text == null || text.isEmpty || text.trim().isEmpty;
  }

  /// Wrap text to specified width
  static List<String> wrapText(String text, int width) {
    final lines = <String>[];
    var currentLine = '';

    for (var word in text.split(' ')) {
      if ((currentLine + ' ' + word).length <= width) {
        currentLine += (currentLine.isEmpty ? '' : ' ') + word;
      } else {
        if (currentLine.isNotEmpty) {
          lines.add(currentLine);
        }
        currentLine = word;
      }
    }

    if (currentLine.isNotEmpty) {
      lines.add(currentLine);
    }

    return lines;
  }

  /// Extract numbers from string
  static List<int> extractNumbers(String text) {
    final regex = RegExp(r'\d+');
    return regex.allMatches(text).map((m) => int.parse(m.group(0)!)).toList();
  }

  /// Count occurrences of substring in string
  static int countOccurrences(String text, String substring) {
    return substring.isEmpty ? 0 : text.split(substring).length - 1;
  }
}
