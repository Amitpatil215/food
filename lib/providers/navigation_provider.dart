import 'package:flutter/foundation.dart';

/// Bottom navigation + optional Plan→Search log target.
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;
  bool _searchAutofocus = false;
  DateTime? _pendingLogDate;
  String? _pendingMealType;

  int get currentIndex => _currentIndex;
  bool get searchAutofocus => _searchAutofocus;
  DateTime? get pendingLogDate => _pendingLogDate;
  String? get pendingMealType => _pendingMealType;
  bool get hasPendingLog => _pendingLogDate != null && _pendingMealType != null;

  void setIndex(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }

  void goToHome() => setIndex(0);

  void goToSearch({bool autofocus = false}) {
    _searchAutofocus = autofocus;
    _currentIndex = 1;
    notifyListeners();
  }

  void goToPlan() => setIndex(2);

  void goToSearchForMeal({
    required DateTime date,
    required String mealType,
    bool autofocus = true,
  }) {
    _pendingLogDate = DateTime(date.year, date.month, date.day);
    _pendingMealType = mealType;
    goToSearch(autofocus: autofocus);
  }

  void clearPendingLog() {
    if (_pendingLogDate == null && _pendingMealType == null) return;
    _pendingLogDate = null;
    _pendingMealType = null;
    notifyListeners();
  }

  void clearSearchAutofocus() {
    if (!_searchAutofocus) return;
    _searchAutofocus = false;
    notifyListeners();
  }
}
