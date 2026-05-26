import 'package:intl/intl.dart';

class CurrencyUtils {
  CurrencyUtils._();

  static final NumberFormat _currencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _decimalFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static String format(double amount) {
    return _currencyFormat.format(amount);
  }

  static String formatDecimal(double amount) {
    return _decimalFormat.format(amount);
  }

  static String formatDiscounted(double original, double discounted) {
    final discount = ((original - discounted) / original * 100).round();
    return '${format(discounted)} (${discount}% off)';
  }

  static String formatWithStrikethrough(double original, double discounted) {
    return '${format(original)} → ${format(discounted)}';
  }

  static String formatTransactionAmount(double amount, String type) {
    final prefix = type == 'CREDIT' || type == 'CASHBACK' ? '+' : '-';
    return '$prefix${format(amount)}';
  }

  static String parseInput(String input) {
    final cleaned = input.replaceAll(RegExp(r'[^\d.]'), '');
    return cleaned.isEmpty ? '0' : cleaned;
  }
}
