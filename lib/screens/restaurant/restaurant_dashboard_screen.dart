import 'package:flutter/material.dart';

class RestaurantDashboardScreen extends StatefulWidget {
  const RestaurantDashboardScreen({super.key});

  @override
  State<RestaurantDashboardScreen> createState() => _RestaurantDashboardScreenState();
}

class _RestaurantDashboardScreenState extends State<RestaurantDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('لوحة تحكم المطعم'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'الطلبات الواردة', icon: Icon(Icons.receipt_long)),
              Tab(text: 'قائمة الطعام', icon: Icon(Icons.restaurant_menu)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildIncomingOrders(), // تبويب الطلبات الجديدة
            _buildMenuManagement(),  // تبويب إدارة الأصناف
          ],
        ),
      ),
    );
  }

  // 1. واجهة الطلبات الواردة للمطعم
  Widget _buildIncomingOrders() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: 2,
      itemBuilder: (context, index) => Card(
        elevation: 4,
        margin: const EdgeInsets.only(bottom: 15),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('طلب رقم #RL-${550 + index}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Chip(label: Text('جديد'), backgroundColor: Colors.orangeAccent),
                ],
              ),
              const Divider(),
              const Text('الأصناف المطلوبة:', style: TextStyle(color: Colors.blue)),
              const Text('• 2 برجر لحم دبل\n• 1 ساندوتش دجاج ليدر\n• 3 مشروب غازي'),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () {},
                      child: const Text('قبول وتجهيز', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                      onPressed: () {},
                      child: const Text('رفض'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // 2. واجهة إدارة قائمة الطعام (Menu)
  Widget _buildMenuManagement() {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: 3,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.fastfood, color: Colors.orange),
          title: Text('صنف ليدر ${index + 1}'),
          subtitle: const Text('السعر: 45 ريال'),
          trailing: Switch(
            value: true, 
            onChanged: (val) {}, 
            activeColor: Colors.green,
          ), // لإيقاف أو تفعيل الصنف في التطبيق
        ),
      ),
    );
  }
}