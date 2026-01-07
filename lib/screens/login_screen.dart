import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../utils/user_prefs.dart';

enum UserType { normal, delivery, restaurant }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserType? selectedType;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController idNumberController = TextEditingController();

  bool _isLoading = false;

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('خطأ'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    if (selectedType == null) {
      _showError('الرجاء اختيار نوع المستخدم');
      return;
    }

    // التحقق من الحقول حسب نوع المستخدم
    if (selectedType == UserType.normal) {
      if (nameController.text.isEmpty ||
          emailController.text.isEmpty ||
          phoneController.text.isEmpty ||
          passwordController.text.isEmpty) {
        _showError('جميع الحقول مطلوبة للمستخدم العادي');
        return;
      }
    } else {
      if (nameController.text.isEmpty ||
          idNumberController.text.isEmpty ||
          phoneController.text.isEmpty ||
          passwordController.text.isEmpty) {
        _showError('جميع الحقول مطلوبة للمندوب أو المطعم');
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      final Map<String, dynamic> bodyData;

      if (selectedType == UserType.normal) {
        bodyData = {
          'name': nameController.text,
          'email': emailController.text,
          'phone': phoneController.text,
          'password': passwordController.text,
          'user_type': 'normal',
        };
      } else {
        bodyData = {
          'name': nameController.text,
          'id_number': idNumberController.text,
          'phone': phoneController.text,
          'password': passwordController.text,
          'user_type':
              selectedType == UserType.delivery ? 'delivery' : 'restaurant',
        };
      }

      final response = await http.post(
        Uri.parse('https://yourapi.com/auth/login'), // لاحقًا تغيّر الرابط
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(bodyData),
      );

      setState(() => _isLoading = false);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        await saveUserData(
          data['token'] ?? '',
          data['user_type'] ?? '',
        );

        // 🔹 حاليًا نعيد الجميع للرئيسية
        Navigator.pushReplacementNamed(context, '/');
      } else {
        _showError('بيانات الدخول غير صحيحة');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showError('فشل الاتصال بالخادم');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'اختر نوع التسجيل',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ChoiceChip(
                    label: const Text('مستخدم عادي'),
                    selected: selectedType == UserType.normal,
                    onSelected: (_) =>
                        setState(() => selectedType = UserType.normal),
                  ),
                  ChoiceChip(
                    label: const Text('مندوب'),
                    selected: selectedType == UserType.delivery,
                    onSelected: (_) =>
                        setState(() => selectedType = UserType.delivery),
                  ),
                  ChoiceChip(
                    label: const Text('مطعم'),
                    selected: selectedType == UserType.restaurant,
                    onSelected: (_) =>
                        setState(() => selectedType = UserType.restaurant),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: selectedType == UserType.normal
                      ? 'الاسم'
                      : 'الاسم الحقيقي',
                ),
              ),

              if (selectedType == UserType.normal)
                TextField(
                  controller: emailController,
                  decoration:
                      const InputDecoration(labelText: 'البريد الإلكتروني'),
                ),

              if (selectedType != UserType.normal)
                TextField(
                  controller: idNumberController,
                  decoration: const InputDecoration(
                      labelText: 'رقم الهوية الوطنية'),
                ),

              TextField(
                controller: phoneController,
                decoration:
                    const InputDecoration(labelText: 'رقم الجوال'),
              ),

              TextField(
                controller: passwordController,
                decoration:
                    const InputDecoration(labelText: 'كلمة المرور'),
                obscureText: true,
              ),

              const SizedBox(height: 24),

              _isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _login,
                        child: const Text('تسجيل الدخول'),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
