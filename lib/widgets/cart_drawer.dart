import 'package:flutter/material.dart';
import '../services/cart_service.dart'; 

class CartDrawer extends StatelessWidget {
  const CartDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // إنشاء نسخة من الخدمة للوصول للبيانات
    final cartService = CartService();
    // استخدام الاسم الصحيح 'items' الموجود في ملف الخدمة
    final List<String> currentItems = cartService.items; 

    return Drawer(
      child: Column(
        children: [
          // إضافة const هنا لتحسين الأداء (حل خطأ severity: 2)
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Center(
              child: Text(
                'سلة الطلبات', 
                style: TextStyle(color: Colors.white, fontSize: 24)
              ),
            ),
          ),
          Expanded(
            child: currentItems.isEmpty
                ? const Center(child: Text('السلة فارغة'))
                : ListView.builder(
                    itemCount: currentItems.length,
                    itemBuilder: (context, index) {
                      final item = currentItems[index];
                      return ListTile(
                        // بما أن القائمة String، نعرض النص مباشرة
                        title: Text(item),
                        leading: const Icon(Icons.shopping_cart),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}