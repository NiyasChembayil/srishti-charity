import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveAuth({
    required String access,
    required String refresh,
    required String role,
  }) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('access', access);
    await pref.setString('refresh', refresh);
    await pref.setString('role', role);
  }

  static Future<Map<String, String?>> getAuth() async {
    final pref = await SharedPreferences.getInstance();
    return {
      'access': pref.getString('access'),
      'refresh': pref.getString('refresh'),
      'role': pref.getString('role'),
    };
  }

  static Future<void> clearAuth() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('access');
    await pref.remove('refresh');
    await pref.remove('role');
  }
}
