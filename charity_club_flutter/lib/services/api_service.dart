import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/app_config.dart';

class ApiService {
  static Future<Map<String, String>> _headers(String? token) async {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<dynamic> get(String endpoint, {String? token}) async {
    final res = await http.get(
      Uri.parse('${AppConfig.baseUrl}$endpoint'),
      headers: await _headers(token),
    );
    return _parse(res);
  }

  static Future<dynamic> post(String endpoint, Map<String, dynamic> data, {String? token}) async {
    final res = await http.post(
      Uri.parse('${AppConfig.baseUrl}$endpoint'),
      headers: await _headers(token),
      body: jsonEncode(data),
    );
    return _parse(res);
  }

  static Future<dynamic> put(String endpoint, Map<String, dynamic> data, {String? token}) async {
    final res = await http.put(
      Uri.parse('${AppConfig.baseUrl}$endpoint'),
      headers: await _headers(token),
      body: jsonEncode(data),
    );
    return _parse(res);
  }

  static dynamic _parse(http.Response res) {
    final body = res.body.isNotEmpty ? jsonDecode(res.body) : {};
    if (res.statusCode >= 200 && res.statusCode < 300) return body;
    throw Exception(body['detail'] ?? body.toString());
  }
}
