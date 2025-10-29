// ignore_for_file: unnecessary_null_comparison

import 'package:intl/intl.dart';

extension NumberConvert on num {
  String get text {
    return NumberFormat.decimalPattern().format(this);
  }
}

String formatNumber(int number) {
  if (number == null) {
    return '0';
  }

  final format = NumberFormat.decimalPattern('en_US');
  return format.format(number);
}