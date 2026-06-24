import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Daily macro goals persisted via SharedPreferences.
class SettingsProvider extends ChangeNotifier {
  static const _kKcal = 'kcal_goal';
  static const _kProtein = 'protein_goal';
  static const _kFat = 'fat_goal';
  static const _kCarbs = 'carbs_goal';

  double kcalGoal = 2000;
  double proteinGoal = 150;
  double fatGoal = 65;
  double carbsGoal = 250;

  SharedPreferences? _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    kcalGoal = _prefs!.getDouble(_kKcal) ?? kcalGoal;
    proteinGoal = _prefs!.getDouble(_kProtein) ?? proteinGoal;
    fatGoal = _prefs!.getDouble(_kFat) ?? fatGoal;
    carbsGoal = _prefs!.getDouble(_kCarbs) ?? carbsGoal;
    notifyListeners();
  }

  Future<void> setGoals({
    double? kcal,
    double? protein,
    double? fat,
    double? carbs,
  }) async {
    if (kcal != null) kcalGoal = kcal;
    if (protein != null) proteinGoal = protein;
    if (fat != null) fatGoal = fat;
    if (carbs != null) carbsGoal = carbs;

    final prefs = _prefs ?? await SharedPreferences.getInstance();
    await prefs.setDouble(_kKcal, kcalGoal);
    await prefs.setDouble(_kProtein, proteinGoal);
    await prefs.setDouble(_kFat, fatGoal);
    await prefs.setDouble(_kCarbs, carbsGoal);
    notifyListeners();
  }
}
