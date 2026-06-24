import 'package:flutter/foundation.dart';

/// Bottom navigation tab index: 0 Home, 1 Search, 2 Plan.
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;
  bool _searchAutofocus = false;

  int get currentIndex => _currentIndex;
  bool get searchAutofocus => _searchAutofocus;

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

  void clearSearchAutofocus() {
    if (!_searchAutofocus) return;
    _searchAutofocus = false;
    notifyListeners();
  }
}
