import 'package:flutter/material.dart';
import 'dart:async';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoginMode = true; // للتبديل بين "دخول" و "إنشاء حساب"
  int loginMethodIndex = 0; // 0 للجوال، 1 للبريد
  String signUpType = 'مستخدم عادي'; // نوع الحساب الجديد

  // المتحكمات
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // التحقق من كلمة المرور (8 أرقام + حرفين على الأقل)
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'يرجى إدخال كلمة المرور';
    if (value.length < 10) return 'يجب أن لا تقل عن 10 خانات';
    int digits = RegExp(r'\d').allMatches(value).length;
    int letters = RegExp(r'[a-zA-Z]').allMatches(value).length;
    if (digits < 8 || letters < 2) return 'مطلوب 8 أرقام وحرفين على الأقل';
    return null;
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
                // --- واجهة تسجيل الدخول ---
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
                // --- واجهة إنشاء حساب جديد ---
                DropdownButtonFormField<String>(
                  value: signUpType,
                  decoration: const InputDecoration(labelText: 'نوع الحساب', border: OutlineInputBorder()),
                  items: ['مستخدم عادي', 'مندوب', 'مطعم'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (val) => setState(() => signUpType = val!),
                ),
                const SizedBox(height: 15),
                _buildField(_nameController, signUpType == 'مستخدم عادي' ? 'الاسم' : 'الاسم الحقيقي (كما في الهوية)', Icons.person),
                if (signUpType != 'مستخدم عادي')
                  _buildField(_idController, 'رقم الهوية الوطنية', Icons.badge, isNumber: true),
              ],

              // الحقول المشتركة (تتغير حسب الاختيار)
              _buildField(
                _identifierController, 
                (isLoginMode && loginMethodIndex == 0) || (!isLoginMode) ? 'رقم الجوال' : 'البريد الإلكتروني',
                (isLoginMode && loginMethodIndex == 0) || (!isLoginMode) ? Icons.phone : Icons.email,
                isNumber: (isLoginMode && loginMethodIndex == 0) || (!isLoginMode)
              ),

              if (!isLoginMode) // في الإنشاء نحتاج البريد والجوال معاً
                 _buildField(TextEditingController(), 'البريد الإلكتروني', Icons.email),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                textAlign: TextAlign.right,
                decoration: const InputDecoration(labelText: 'كلمة المرور', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                validator: _validatePassword,
              ),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) _showOTPDialog();
                  },
                  child: Text(isLoginMode ? 'دخول' : 'إنشاء الحساب وتأكيد الكود'),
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
        validator: (v) => v!.isEmpty ? 'هذا الحقل مطلوب' : null,
      ),
    );
  }

  void _showOTPDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => OTPDialog(
        target: isLoginMode ? (loginMethodIndex == 0 ? "رقم الجوال" : "البريد") : "الجوال والبريد",
      ),
    );
  }
}

// --- كلاس العد التنازلي (دقيقة واحدة) ---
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
      if (_seconds > 0) setState(() => _seconds--);
      else _timer?.cancel();
    });
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تأكيد الكود', textAlign: TextAlign.right),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('تم إرسال كود التحقق إلى ${widget.target}'),
          const SizedBox(height: 15),
          const TextField(textAlign: TextAlign.center, decoration: InputDecoration(hintText: '* * * *')),
          const SizedBox(height: 10),
          Text('إعادة الإرسال خلال: $_seconds ثانية', style: const TextStyle(color: Colors.red)),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: _seconds > 0 ? () => Navigator.pop(context) : null,
          child: const Text('تأكيد'),
        ),
      ],
    );
  }
}