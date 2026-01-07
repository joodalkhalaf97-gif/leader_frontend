import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as osm;

class OrderTrackingDetailScreen extends StatelessWidget {
  const OrderTrackingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const driverPos = osm.LatLng(24.9668, 41.2000);
    const customerPos = osm.LatLng(24.9700, 41.2100);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبع الطلب المباشر'),
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 1. طبقة الخريطة (الخلفية)
          FlutterMap(
            options: const MapOptions(
              initialCenter: driverPos,
              initialZoom: 14.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.app',
              ),
              const MarkerLayer(
                markers: [
                  Marker(
                    point: driverPos,
                    width: 50,
                    height: 50,
                    child: Icon(Icons.directions_car, color: Colors.blue, size: 40),
                  ),
                  Marker(
                    point: customerPos,
                    width: 50,
                    height: 50,
                    child: Icon(Icons.person_pin_circle, color: Colors.red, size: 40),
                  ),
                ],
              ),
            ],
          ),

          // 2. طبقة تفاصيل الطلب والمندوب (تظهر في الأسفل)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // تفاصيل المندوب
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.blueGrey,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'المندوب: أحمد محمد',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text('تويوتا كورولا - أ ب ج 123'),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {}, // وظيفة الاتصال
                        icon: const Icon(Icons.phone, color: Colors.green),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  // تفاصيل الطلب
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('رقم الطلب: #54321', style: TextStyle(color: Colors.grey)),
                      Text('الوقت المتوقع: 15 دقيقة', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // حالة الطلب
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('تأكيد الاستلام'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}