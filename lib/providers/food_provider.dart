import 'package:flutter/foundation.dart';

/// Food catalog state — wired to Drift in Phase 3.
class FoodProvider extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  /// Placeholder until FoodRepository is connected (Phase 3).
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    _isLoading = false;
    notifyListeners();
  }
}
