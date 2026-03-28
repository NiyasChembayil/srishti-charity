import 'package:flutter/foundation.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  String? _accessToken;
  String? _role;
  bool loading = false;
  String? error;

  bool get isAuthenticated => _accessToken != null;
  String? get token => _accessToken;
  String? get userRole => _role;

  Future<void> login(String phone, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final data = await ApiService.post('/accounts/login/', {'phone': phone, 'password': password});
      _accessToken = data['access'];
      _role = data['user']['role'];
      await StorageService.saveAuth(access: data['access'], refresh: data['refresh'], role: _role!);
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> tryAutoLogin() async {
    loading = true;
    notifyListeners();
    final saved = await StorageService.getAuth();
    _accessToken = saved['access'];
    _role = saved['role'];
    loading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _accessToken = null;
    _role = null;
    await StorageService.clearAuth();
    notifyListeners();
  }
}
