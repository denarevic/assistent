import 'package:intl/intl.dart';

class Formatters {
  static String money(double value) {
    return NumberFormat.currency(symbol: "₽", decimalDigits: 0).format(value);
  }

  static String date(DateTime date) {
    return DateFormat("dd MMM yyyy").format(date);
  }
}
