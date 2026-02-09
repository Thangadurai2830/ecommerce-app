import 'package:intl/intl.dart';

/// Data formatting utilities (currency, date, etc.).
class Formatters {
  Formatters._();

  static String currency(double value, [String symbol = '\$']) {
    return NumberFormat.currency(symbol: symbol).format(value);
  }

  static String date(DateTime date) {
    return DateFormat.yMd().format(date);
  }
}
