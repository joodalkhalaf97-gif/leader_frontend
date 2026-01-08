import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async'; // ضروري لاستخدام TimeoutException

class ApiService {
  // تأكد أن الـ IP هو نفسه IP الكمبيوتر الذي يعمل عليه السيرفر
  final String baseUrl = "http://192.168.10.85:8000";

  // 1. دالة تسجيل مستخدم جديد (محدثة مع وقت انتظار أطول)
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String userType, 
    String? idNumber,         
  }) async {
    final url = Uri.parse('$baseUrl/auth/register');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'user_type': userType,
          'id_number': idNumber,
        }),
      ).timeout(const Duration(seconds: 30)); // زيادة وقت الانتظار لضمان وصول الإيميل

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("✅ تم التسجيل وإرسال الكود للبريد");
        return true;
      } else {
        final errorDetail = jsonDecode(response.body)['detail'];
        print("❌ خطأ من السيرفر: $errorDetail");
        return false;
      }
    } on TimeoutException catch (_) {
      print("❌ فشل الاتصال: السيرفر استغرق وقتاً طويلاً في إرسال الإيميل");
      return false;
    } catch (e) {
      print("❌ خطأ اتصال (التسجيل): $e");
      return false;
    }
  }

  // 2. دالة التحقق من كود الـ OTP (جديدة)
  Future<bool> verifyOTP(String email, String otp) async {
    final url = Uri.parse('$baseUrl/auth/verify-otp');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'otp': otp,
        }),
      );

      if (response.statusCode == 200) {
        print("✅ تم تفعيل الحساب بنجاح");
        return true;
      } else {
        print("❌ كود خاطئ: ${response.body}");
        return false;
      }
    } catch (e) {
      print("❌ خطأ في عملية التحقق: $e");
      return false;
    }
  }

  // 3. دالة تسجيل الدخول
  Future<bool> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'username': email, 
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', data['access_token']);
        
        print("✅ تم تسجيل الدخول بنجاح");
        return true;
      } else {
        // إذا كان الحساب غير مفعل، سيظهر الخطأ هنا
        final error = jsonDecode(response.body)['detail'];
        print("❌ فشل الدخول: $error");
        return false;
      }
    } catch (e) {
      print("❌ خطأ اتصال (الدخول): $e");
      return false;
    }
  }

  // 4. دالة تسجيل الخروج
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
  }
}