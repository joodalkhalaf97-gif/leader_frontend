import 'package:flutter/material.dart';
import 'orders/my_orders_screen.dart';
import 'settings/settings_screen.dart';
import 'categories/categories_screen.dart'; // الملف الجديد

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 3; // الرئيسية تفتح أولاً

  final List<Widget> _screens = [
    const SettingsScreen(),
    const MyOrdersScreen(),
    const CategoriesScreen(), // شاشة الأقسام والبحث
    const MainAdsScreen(),    // شاشة الإعلانات (الرئيسية)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'طلباتي'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'الأقسام'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
        ],
      ),
    );
  }
}

// --- شاشة الرئيسية (للإعلانات فقط) ---
class MainAdsScreen extends StatelessWidget {
  const MainAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
      child: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          // 1. صندوق البحث العام في الأعلى
          TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: 'بحث عام عن مطاعم، صيدليات...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 2. قسم الإعلانات
          const Text('آخر العروض والإعلانات', 
            textAlign: TextAlign.right, 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          
          // --- تم تعديل هذا الجزء لاستخدام Image.network مع معالجة الأخطاء ---
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 180,
              width: double.infinity,
              color: Colors.blue[50], // خلفية احتياطية
              child: Image.network(
                'https://via.placeholder.com/400x180?text=Leader+Offers',
                fit: BoxFit.cover,
                // معالجة الخطأ في حال فشل التحميل
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
                        SizedBox(height: 8),
                        Text(
                          'تعذر تحميل الإعلان حالياً',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
                // إظهار مؤشر تحميل أثناء جلب الصورة
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.blue,
                    ),
                  );
                },
              ),
            ),
          ),
          
          const SizedBox(height: 15),
          const Card(
            child: ListTile(
              leading: Icon(Icons.flash_on, color: Colors.orange),
              title: Text('عرض اليوم: خصم خاص', textAlign: TextAlign.right),
              subtitle: Text('اطلب الآن واستفد من العروض', textAlign: TextAlign.right),
            ),
          ),
        ],
      ),
    );
  }
}