import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة تجريبية للتنبيهات (في المستقبل ستأتي من الباك إند)
    final List<Map<String, String>> notifications = [
      {
        'title': 'تم قبول طلبك!',
        'body': 'مطعم ليدر بدأ في تحضير وجبتك الآن.',
        'time': 'منذ 5 دقائق',
        'type': 'order'
      },
      {
        'title': 'خصم 20% لفترة محدودة',
        'body': 'استخدم كود LEADER20 واحصل على خصم فوري.',
        'time': 'منذ ساعتين',
        'type': 'offer'
      },
      {
        'title': 'المندوب قريب منك',
        'body': 'المندوب أحمد على بعد 1 كم من موقعك.',
        'time': 'منذ 15 دقيقة',
        'type': 'delivery'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('التنبيهات'),
        centerTitle: true,
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = notifications[index];
                return ListTile(
                  leading: _buildLeadingIcon(item['type']!),
                  title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['body']!),
                      const SizedBox(height: 5),
                      Text(item['time']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () {
                    // الانتقال لتفاصيل التنبيه أو الطلب
                  },
                );
              },
            ),
    );
  }

  // أيقونة مختلفة حسب نوع التنبيه
  Widget _buildLeadingIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'order': icon = Icons.restaurant; color = Colors.orange; break;
      case 'offer': icon = Icons.local_offer; color = Colors.red; break;
      case 'delivery': icon = Icons.delivery_dining; color = Colors.blue; break;
      default: icon = Icons.notifications; color = Colors.grey;
    }

    return CircleAvatar(
      backgroundColor: color.withOpacity(0.1),
      child: Icon(icon, color: color),
    );
  }

  // واجهة في حال لا توجد تنبيهات
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 20),
          const Text('لا توجد تنبيهات حالياً', style: TextStyle(color: Colors.grey, fontSize: 18)),
        ],
      ),
    );
  }
}