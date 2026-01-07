import 'package:flutter/material.dart';

class DriverDashboardScreen extends StatefulWidget {
  const DriverDashboardScreen({super.key});

  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  // دالة لتحديث الطلبات الجديدة
  Future<void> _refreshOrders() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة تحكم المندوب'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // 1. ملخص الإحصائيات (الطلبات المنفذة والأرباح)
          _buildDriverStats(),

          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('طلبات قريبة منك (قيد الانتظار)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Icon(Icons.filter_list, color: Colors.blue),
              ],
            ),
          ),

          // 2. قائمة الطلبات المتاحة للمندوب لقبولها
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshOrders,
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) => _buildOrderCard(index),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // بطاقة إحصائيات المندوب
  Widget _buildDriverStats() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(label: 'تم توصيلها', value: '12'),
          _StatItem(label: 'أرباح اليوم', value: '150 ريال'),
          _StatItem(label: 'التقييم', value: '4.9 ⭐'),
        ],
      ),
    );
  }

  // بطاقة تفاصيل الطلب للمندوب
  Widget _buildOrderCard(int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('طلب رقم #${2000 + index}', style: const TextStyle(fontWeight: FontWeight.bold)),
                const Text('قيمة التوصيل: 15 ريال', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(),
            _locationRow(Icons.store, 'من: مطعم ليدر (قارا)'),
            const SizedBox(height: 5),
            _locationRow(Icons.location_on, 'إلى: حي الربوة (سكاكا)'),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {}, // عرض التفاصيل
                    child: const Text('عرض التفاصيل'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () => _showAcceptDialog(),
                    child: const Text('قبول الطلب', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _locationRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  void _showAcceptDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد القبول'),
        content: const Text('هل أنت متأكد من رغبتك في قبول هذا الطلب وبدء التوصيل؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('تأكيد')),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label, value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}