import 'package:intl/intl.dart';

/// Formats a date as `yyyy-MM-dd` for Drift log storage.
String formatLogDate(DateTime date) =>
    DateFormat('yyyy-MM-dd').format(DateTime(date.year, date.month, date.day));

DateTime parseLogDate(String value) => DateFormat('yyyy-MM-dd').parse(value);
