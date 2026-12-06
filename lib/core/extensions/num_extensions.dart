import 'package:intl/intl.dart';

extension NumExtensions on num {
  String toCurrency([String symbol = '₹']) {
    final format = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return format.format(this);
  }

  String toPercentage() {
    return '${toStringAsFixed(1)}%';
  }
}
