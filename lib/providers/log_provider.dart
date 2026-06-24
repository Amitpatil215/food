import 'package:flutter/foundation.dart';
import 'package:food/data/app_services.dart';

class LogProvider extends ChangeNotifier {
  bool _isLoading = true;
  int _entryCount = 0;

  bool get isLoading => _isLoading;
  int get entryCount => _entryCount;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _entryCount = await AppServices.instance.logRepository.count();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
