import 'package:flutter/foundation.dart';

/// Daily macro goals — defaults from docs/IMPLEMENTATION_PLAN.md.
class SettingsProvider extends ChangeNotifier {
  double kcalGoal = 2000;
  double proteinGoal = 150;
  double fatGoal = 65;
  double carbsGoal = 250;

  Future<void> initialize() async {
    // SharedPreferences in a later phase.
    notifyListeners();
  }
}
