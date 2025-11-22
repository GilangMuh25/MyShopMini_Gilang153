import 'package:intl/intl.dart';

String formatCurrency(num value) {
  final formatter = NumberFormat.decimalPattern('id_ID');
  return formatter.format(value);
}
