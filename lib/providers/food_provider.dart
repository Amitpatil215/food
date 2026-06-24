import 'package:flutter/foundation.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/services/seed_service.dart';

class FoodProvider extends ChangeNotifier {
  List<FoodItemModel> _foods = [];
  bool _isLoading = true;
  SeedResult? _lastSeed;
  String? _error;

  List<FoodItemModel> get foods => List.unmodifiable(_foods);
  bool get isLoading => _isLoading;
  SeedResult? get lastSeed => _lastSeed;
  String? get error => _error;
  int get count => _foods.length;

  Future<void> initialize() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final services = AppServices.instance;
      _lastSeed = await services.seedService.seedIfNeeded();
      _foods = await services.foodRepository.getAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    _foods = await AppServices.instance.foodRepository.getAll();
    notifyListeners();
  }

  List<FoodItemModel> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return foods;
    return foods.where((f) => f.name.toLowerCase().contains(q)).toList();
  }
}
