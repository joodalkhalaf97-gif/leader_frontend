import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// --- 1. كلاس الخدمة (API Service) ---
class ApiService {
  final String baseUrl = "http://192.168.10.85:8000";

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String type,
    String? idNumber,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'user_type': type,
          'id_number': idNumber,
        }),
      ).timeout(const Duration(seconds: 15));
      return (response.statusCode == 200 || response.statusCode == 201);
    } catch (e) {
      print("خطأ تسجيل: $e");
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'username': email, 'password': password},
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', data['access_token']);
        return true;
      }
      return false;
    } catch (e) {
      print("خطأ دخول: $e");
      return false;
    }
  }
}

// --- 2. واجهة تسجيل الدخول وإنشاء الحساب ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ApiService _apiService = ApiService();
  bool isLoginMode = true;
  int loginMethodIndex = 0; 
  String signUpType = 'مستخدم عادي';

  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _handleAuth() async {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (c) => const Center(child: CircularProgressIndicator()),
      );

      bool success;
      if (isLoginMode) {
        success = await _apiService.login(_identifierController.text, _passwordController.text);
      } else {
        success = await _apiService.register(
          name: _nameController.text,
          email: _identifierController.text,
          password: _passwordController.text,
          type: signUpType,
          idNumber: signUpType != 'مستخدم عادي' ? _idController.text : null,
        );
      }

      if (!mounted) return;
      Navigator.pop(context); // إغلاق دائرة التحميل

      if (success) {
        _showOTPDialog();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('فشل العملية: تأكد من السيرفر أو البيانات')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isLoginMode ? 'تسجيل الدخول' : 'إنشاء حساب جديد')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              if (isLoginMode) ...[
                DefaultTabController(
                  length: 2,
                  child: TabBar(
                    onTap: (index) => setState(() => loginMethodIndex = index),
                    tabs: const [
                      Tab(icon: Icon(Icons.phone), text: "رقم الجوال"),
                      Tab(icon: Icon(Icons.email), text: "البريد الإلكتروني"),
                    ],
                    labelColor: Colors.blue,
                  ),
                ),
                const SizedBox(height: 20),
              ] else ...[
                DropdownButtonFormField<String>(
                  value: signUpType,
                  decoration: const InputDecoration(labelText: 'نوع الحساب', border: OutlineInputBorder()),
                  items: ['مستخدم عادي', 'مندوب', 'مطعم']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) => setState(() => signUpType = val!),
                ),
                const SizedBox(height: 15),
                _buildField(_nameController, signUpType == 'مستخدم عادي' ? 'الاسم' : 'الاسم التجاري', Icons.person),
                if (signUpType != 'مستخدم عادي')
                  _buildField(_idController, 'رقم الهوية / السجل', Icons.badge, isNumber: true),
              ],

              _buildField(
                _identifierController, 
                (isLoginMode && loginMethodIndex == 0) ? 'رقم الجوال' : 'البريد الإلكتروني',
                (isLoginMode && loginMethodIndex == 0) ? Icons.phone : Icons.email,
                isNumber: (isLoginMode && loginMethodIndex == 0)
              ),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(labelText: 'كلمة المرور', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                validator: (v) => (v == null || v.length < 6) ? 'كلمة المرور قصيرة' : null,
              ),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: _handleAuth,
                  child: Text(isLoginMode ? 'دخول' : 'إنشاء حساب $signUpType'),
                ),
              ),

              TextButton(
                onPressed: () => setState(() => isLoginMode = !isLoginMode),
                child: Text(isLoginMode ? 'ليس لديك حساب؟ سجل الآن' : 'لديك حساب بالفعل؟ دخول'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctr, String label, IconData icon, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: ctr,
        textAlign: TextAlign.right,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: const OutlineInputBorder()),
        validator: (v) => (v == null || v.isEmpty) ? 'الحقل مطلوب' : null,
      ),
    );
  }

  void _showOTPDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => OTPDialog(target: _identifierController.text),
    );
  }
}

// --- 3. نافذة تأكيد الكود (OTP) ---
class OTPDialog extends StatefulWidget {
  final String target;
  const OTPDialog({super.key, required this.target});

  @override
  State<OTPDialog> createState() => _OTPDialogState();
}

class _OTPDialogState extends State<OTPDialog> {
  int _seconds = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds > 0) {
        if (mounted) setState(() => _seconds--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تأكيد الكود', textAlign: TextAlign.right),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // هنا تم تصحيح الخطأ باستخدام widget.target
          Text('تم إرسال كود التحقق إلى ${widget.target}'),
          const SizedBox(height: 15),
          const TextField(textAlign: TextAlign.center, decoration: InputDecoration(hintText: '* * * *')),
          const SizedBox(height: 10),
          Text('إعادة الإرسال خلال: $_seconds ثانية', style: const TextStyle(color: Colors.red)),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('تأكيد'),
        ),
      ],
    );
  }
}