import 'package:flutter/foundation.dart';

/// Selected date on the Plan screen.
class DateProvider extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void selectDate(DateTime date) {
    _selectedDate = DateTime(date.year, date.month, date.day);
    notifyListeners();
  }

  void selectToday() => selectDate(DateTime.now());
}
