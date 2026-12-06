import 'package:intl/intl.dart';

class Formatter {
  static String formatAmount(double amount) {
    return NumberFormat.simpleCurrency(decimalDigits: 2).format(amount);
  }

  static String formatPhoneNumber(String phone) {
    // Basic formatting helper
    if (phone.length == 10) {
      return '(${phone.substring(0, 3)}) ${phone.substring(3, 6)}-${phone.substring(6)}';
    }
    return phone;
  }
}
