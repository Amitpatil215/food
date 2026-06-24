import 'package:flutter/foundation.dart';

/// Meal log state — wired to Drift in Phase 3.
class LogProvider extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    _isLoading = false;
    notifyListeners();
  }
}
