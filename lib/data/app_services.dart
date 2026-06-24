import 'package:flutter/foundation.dart';
import 'package:food/data/database/app_database.dart';
import 'package:food/data/repositories/food_repository.dart';
import 'package:food/data/repositories/log_repository.dart';
import 'package:food/data/services/seed_service.dart';

/// Wires Drift database, repositories, and seed service.
class AppServices {
  AppServices._({
    required this.database,
    required this.foodRepository,
    required this.logRepository,
    required this.seedService,
  });

  final AppDatabase database;
  final FoodRepository foodRepository;
  final LogRepository logRepository;
  final SeedService seedService;

  static AppServices? _instance;

  static AppServices get instance {
    final i = _instance;
    if (i == null) {
      throw StateError('AppServices not initialized. Call open() first.');
    }
    return i;
  }

  static Future<AppServices> open({AppDatabase? database}) async {
    if (_instance != null) return _instance!;
    final db = database ?? AppDatabase();
    final services = AppServices._(
      database: db,
      foodRepository: FoodRepository(db),
      logRepository: LogRepository(db),
      seedService: SeedService(db),
    );
    _instance = services;
    return services;
  }

  Future<void> close() => database.close();

  @visibleForTesting
  static Future<void> resetForTest() async {
    await _instance?.close();
    _instance = null;
  }
}
