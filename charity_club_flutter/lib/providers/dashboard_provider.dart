import 'package:flutter/foundation.dart';
import '../services/api_service.dart';

class DashboardProvider extends ChangeNotifier {
  Map<String, dynamic> data = {};
  bool loading = false;

  Future<void> fetchDashboard(String token) async {
    loading = true;
    notifyListeners();
    data = await ApiService.get('/members/dashboard/', token: token);
    loading = false;
    notifyListeners();
  }
}
