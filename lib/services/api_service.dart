import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // الرابط الأساسي للباك إند - تم تصحيح الإملاء وتجهيزه للربط
  static const String baseUrl = 'http://10.0.2.2:3000/api'; 

  // دالة جلب الهيدر مع التوكن للأمان
  Future<Map<String, String>> _getHeaders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // دالة تسجيل الدخول - تم تصحيح المسار والمنطق
  Future<http.Response> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      return response;
    } catch (e) {
      throw Exception('خطأ في الاتصال بالسيرفر: $e');
    }
  }

  // دالة جلب البيانات العامة (مثل المنتجات)
  Future<http.Response> getData(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    try {
      final response = await http.get(
        url,
        headers: await _getHeaders(),
      );
      return response;
    } catch (e) {
      throw Exception('تعذر جلب البيانات من $endpoint: $e');
    }
  }

  // دالة إرسال البيانات (مثل إنشاء طلب جديد)
  Future<http.Response> postData(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    try {
      final response = await http.post(
        url,
        headers: await _getHeaders(),
        body: jsonEncode(data),
      );
      return response;
    } catch (e) {
      throw Exception('تعذر إرسال البيانات إلى $endpoint: $e');
    }
  }
}