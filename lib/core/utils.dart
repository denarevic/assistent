import 'package:intl/intl.dart';

String formatCurrency(double value) {
  final formatter = NumberFormat.currency(locale: 'ru_RU', symbol: '₽');
  return formatter.format(value);
}

String formatDate(DateTime dt) {
  return DateFormat('dd.MM.yyyy').format(dt);
}