import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تتبع طلبك')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text('مندوب التوصيل: أحمد محمد'),
                subtitle: Text('جاري التوصيل إلى موقعك'),
                trailing: Icon(Icons.phone, color: Colors.green),
              ),
            ),
            const SizedBox(height: 30),
            _buildStep("تم استلام الطلب", true),
            _buildStep("جاري تجهيز الطلب", true),
            _buildStep("الطلبات في الطريق إليك", true),
            _buildStep("تم التوصيل", false),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String title, bool isDone) {
    return Row(
      children: [
        Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked, color: isDone ? Colors.blue : Colors.grey),
        const SizedBox(width: 15),
        Text(title, style: TextStyle(fontSize: 16, color: isDone ? Colors.black : Colors.grey)),
      ],
    );
  }
}