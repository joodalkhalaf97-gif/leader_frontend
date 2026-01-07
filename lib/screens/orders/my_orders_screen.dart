import 'package:flutter/material.dart';
import 'order_tracking_detail_screen.dart'; // تأكد من إنشاء هذا الملف

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  Future<void> _refreshOrders() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: AppBar(
            bottom: const TabBar(
              tabs: [
                Tab(text: 'الطلبات الحالية'),
                Tab(text: 'طلباتي السابقة'),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            RefreshIndicator(onRefresh: _refreshOrders, child: _buildCurrentList()),
            RefreshIndicator(onRefresh: _refreshOrders, child: _buildPastList()),
          ],
        ),
      ),
    );
  }

  // --- قسم الطلبات الحالية المعدل (بدون ExpansionTile) ---
  Widget _buildCurrentList() {
    return ListView.builder(
      itemCount: 1, 
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) => Card(
        margin: const EdgeInsets.all(12),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: ListTile(
          contentPadding: const EdgeInsets.all(15),
          leading: const Icon(Icons.delivery_dining, color: Colors.blue, size: 40),
          title: const Text(
            'طلب من مطعم ليدر #1024', 
            style: TextStyle(fontWeight: FontWeight.bold)
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              const Text('الحالة: جاري التوصيل الآن', style: TextStyle(color: Colors.green)),
              const SizedBox(height: 5),
              Text('اضغط لتتبع المندوب على الخريطة', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
          trailing: const Icon(Icons.map_outlined, color: Colors.blue),
          onTap: () {
            // الانتقال لشاشة التتبع والخريطة
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const OrderTrackingDetailScreen()),
            );
          },
        ),
      ),
    );
  }

  // --- قسم طلباتي السابقة ---
  Widget _buildPastList() {
    return ListView.builder(
      itemCount: 3,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: const Icon(Icons.check_circle, color: Colors.grey),
          title: Text('طلب مكتمل #${500 + index}'),
          subtitle: Text('التاريخ: 2024-01-05\nالإجمالي: 85 ريال'),
          isThreeLine: true,
        ),
      ),
    );
  }
}