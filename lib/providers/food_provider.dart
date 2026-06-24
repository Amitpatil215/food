import 'package:flutter/foundation.dart';
import 'package:food/core/food_recommendations.dart';
import 'package:food/data/app_services.dart';
import 'package:food/data/constants/food_filter.dart';
import 'package:food/data/models/food_item_model.dart';
import 'package:food/data/repositories/food_repository.dart';
import 'package:food/data/repositories/log_repository.dart';
import 'package:food/data/services/seed_service.dart';

class FoodProvider extends ChangeNotifier {
  FoodProvider({
    FoodRepository? foodRepository,
    LogRepository? logRepository,
    SeedService? seedService,
  })  : _foodRepo = foodRepository,
        _logRepo = logRepository,
        _seedService = seedService;

  final FoodRepository? _foodRepo;
  final LogRepository? _logRepo;
  final SeedService? _seedService;

  FoodRepository get foodRepo =>
      _foodRepo ?? AppServices.instance.foodRepository;
  LogRepository get logRepo => _logRepo ?? AppServices.instance.logRepository;
  SeedService get seedService =>
      _seedService ?? AppServices.instance.seedService;

  List<FoodItemModel> _foods = [];
  List<String> _recentFoodIds = [];
  String _searchQuery = '';
  final Set<String> _activeFilters = {FoodFilter.all};
  bool _isLoading = true;
  SeedResult? _lastSeed;
  String? _error;

  List<FoodItemModel> get foods => List.unmodifiable(_foods);
  List<String> get recentFoodIds => List.unmodifiable(_recentFoodIds);
  String get searchQuery => _searchQuery;
  Set<String> get activeFilters => Set.unmodifiable(_activeFilters);
  bool get isLoading => _isLoading;
  SeedResult? get lastSeed => _lastSeed;
  String? get error => _error;
  int get count => _foods.length;

  FoodItemModel? getById(String id) {
    try {
      return _foods.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }

  List<FoodItemModel> get filteredFoods {
    var list = _foods;

    final q = _searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((f) => f.name.toLowerCase().contains(q)).toList();
    }

    if (_activeFilters.contains(FoodFilter.all) || _activeFilters.isEmpty) {
      return list;
    }

    return list.where(_matchesActiveFilters).toList();
  }

  /// Ordered list for Search — recommendations when idle, relevance/recency when active.
  List<FoodItemModel> get searchDisplayFoods {
    if (!hasSearchOrFilters) {
      return buildRecommendedFoods(
        all: _foods,
        recentIds: _recentFoodIds,
        getById: getById,
      );
    }

    var list = List<FoodItemModel>.from(filteredFoods);
    final q = _searchQuery.trim();

    if (_activeFilters.contains(FoodFilter.recent)) {
      list = sortFoodsByRecency(list, _recentFoodIds);
    } else if (q.isNotEmpty) {
      list = sortFoodsByRelevance(list, q);
    }

    return list;
  }

  bool get isShowingRecommendations => !hasSearchOrFilters;

  bool _matchesActiveFilters(FoodItemModel food) {
    for (final filter in _activeFilters) {
      if (filter == FoodFilter.all) continue;
      if (filter == FoodFilter.highProtein &&
          !(food.tags.contains(FoodFilter.highProtein) ||
              food.proteinPer100g >= 10)) {
        return false;
      }
      if (filter == FoodFilter.lowCarb &&
          !(food.tags.contains(FoodFilter.lowCarb) ||
              food.carbsPer100g < 15)) {
        return false;
      }
      if (filter == FoodFilter.veg && !food.tags.contains(FoodFilter.veg)) {
        return false;
      }
      if (filter == FoodFilter.recent &&
          !_recentFoodIds.contains(food.id)) {
        return false;
      }
    }
    return true;
  }

  Future<void> initialize() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _lastSeed = await seedService.seedIfNeeded();
      await refresh();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    _foods = await foodRepo.getAll();
    _recentFoodIds = await logRepo.getRecentFoodIds();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFilter(String filter) {
    if (filter == FoodFilter.all) {
      _activeFilters
        ..clear()
        ..add(FoodFilter.all);
    } else {
      _activeFilters.remove(FoodFilter.all);
      if (_activeFilters.contains(filter)) {
        _activeFilters.remove(filter);
        if (_activeFilters.isEmpty) _activeFilters.add(FoodFilter.all);
      } else {
        _activeFilters.add(filter);
      }
    }
    notifyListeners();
  }

  bool get hasSearchOrFilters =>
      _searchQuery.trim().isNotEmpty ||
      !_activeFilters.contains(FoodFilter.all);

  void clearFilters() {
    _activeFilters
      ..clear()
      ..add(FoodFilter.all);
    _searchQuery = '';
    notifyListeners();
  }

  Future<void> addCustom(FoodItemModel item) async {
    await foodRepo.insertCustom(item);
    await refresh();
  }

  Future<void> updateCustom(FoodItemModel item) async {
    await foodRepo.updateCustom(item);
    await refresh();
  }

  Future<void> deleteCustom(String id) async {
    await foodRepo.deleteCustom(id);
    await refresh();
  }
}
