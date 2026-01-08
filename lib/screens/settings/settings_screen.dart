import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/login_screen.dart'; 
import 'about_screen.dart'; 
import 'notifications_screen.dart'; // تأكد من إنشاء هذا الملف في نفس المجلد

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isLoggedIn = false;
  String _userName = "زائر";
  String _userEmail = "تصفح التطبيق الآن";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (mounted) {
      setState(() {
        _isLoggedIn = token != null;
        if (_isLoggedIn) {
          _userName = "مستخدم ليدر"; 
          _userEmail = "مرحباً بك مجدداً";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(_userName),
            accountEmail: Text(_userEmail),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                _isLoggedIn ? Icons.person : Icons.person_outline,
                size: 40,
                color: Colors.blue,
              ),
            ),
            decoration: const BoxDecoration(color: Colors.blue),
          ),
          
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('الملف الشخصي'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              if (!_isLoggedIn) {
                _showLoginAlert(context);
              } else {
                // هنا ننتقل لصفحة الملف الشخصي مستقبلاً
              }
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: const Text('التنبيهات'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // تم الربط بنجاح
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationsScreen()),
              );
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('اللغة'),
            trailing: const Text('العربية', style: TextStyle(color: Colors.grey)),
            onTap: () {},
          ),
          
          const Divider(),
          
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('عن تطبيق Leader'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // ملاحظة: تم إزالة const من هنا لتجنب أخطاء البناء إذا كانت الشاشة غير ثابتة
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),

          ListTile(
            leading: Icon(
              _isLoggedIn ? Icons.logout : Icons.login,
              color: _isLoggedIn ? Colors.red : Colors.green,
            ),
            title: Text(
              _isLoggedIn ? 'تسجيل الخروج' : 'تسجيل الدخول',
              style: TextStyle(
                color: _isLoggedIn ? Colors.red : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              if (_isLoggedIn) {
                _showLogoutDialog(context);
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  void _showLoginAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تنبيه', textAlign: TextAlign.right),
        content: const Text('يجب تسجيل الدخول للوصول إلى هذه الميزة', textAlign: TextAlign.right),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
            },
            child: const Text('تسجيل دخول'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('تسجيل الخروج', textAlign: TextAlign.right),
          content: const Text('هل أنت متأكد أنك تريد تسجيل الخروج؟', textAlign: TextAlign.right),
          actions: [
            TextButton(
              child: const Text('إلغاء'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('خروج', style: TextStyle(color: Colors.white)),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('access_token');

                if (context.mounted) {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (Route<dynamic> route) => false,
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }
}