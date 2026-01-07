import 'package:shared_preferences/shared_preferences.dart';

/// حفظ بيانات المستخدم بعد تسجيل الدخول
Future<void> saveUserData(String token, String userType) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('token', token);
  await prefs.setString('user_type', userType);
}

/// استرجاع بيانات المستخدم
Future<Map<String, String>?> getUserData() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  final userType = prefs.getString('user_type');
  if (token != null && userType != null) {
    return {'token': token, 'user_type': userType};
  }
  return null;
}

/// مسح بيانات المستخدم عند تسجيل الخروج
Future<void> clearUserData() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('token');
  await prefs.remove('user_type');
}
