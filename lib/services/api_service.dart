import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// ⚠️ IP اللابتوب (صحيح)
const String baseUrl = 'http://192.168.10.85:8000';

class ApiService {
  /// ==========================
  /// Token Storage
  /// ==========================
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  /// ==========================
  /// Register User (JSON ✔️)
  /// ==========================
  static Future<bool> registerUser(
      String name, String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/register');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 201) return true;

    print('Register error: ${response.body}');
    return false;
  }

  /// ==========================
  /// Login User (FORM DATA ✔️)
  /// ==========================
  static Future<bool> loginUser(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'username': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await saveToken(data['access_token']);
      return true;
    }

    print('Login error: ${response.body}');
    return false;
  }

  /// ==========================
  /// Login Driver
  /// ==========================
  static Future<bool> loginDriver(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login/driver');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'username': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await saveToken(data['access_token']);
      return true;
    }

    print('Driver login error: ${response.body}');
    return false;
  }

  /// ==========================
  /// Login Restaurant
  /// ==========================
  static Future<bool> loginRestaurant(
      String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login/restaurant');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'username': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await saveToken(data['access_token']);
      return true;
    }

    print('Restaurant login error: ${response.body}');
    return false;
  }

  /// ==========================
  /// Get User Profile
  /// ==========================
  static Future<Map<String, dynamic>?> getMe() async {
    final token = await getToken();
    if (token == null) return null;

    final url = Uri.parse('$baseUrl/users/me');

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    print('Get Me error: ${response.body}');
    return null;
  }
}
