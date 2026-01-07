import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // إحداثيات افتراضية للمطعم والعميل وموقع المندوب الحالي
  static const LatLng _restaurantLoc = LatLng(29.8871, 40.2240); // مطعم ليدر
  static const LatLng _customerLoc = LatLng(29.8900, 40.2300);   // موقع العميل
  static const LatLng _driverLoc = LatLng(29.8885, 40.2270);     // المندوب في الطريق

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تتبع طلبك')),
      body: Column(
        children: [
          // 1. قسم الخريطة التفاعلية
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4, // تأخذ 40% من الشاشة
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(target: _driverLoc, zoom: 15),
              markers: {
                const Marker(markerId: MarkerId('restaurant'), position: _restaurantLoc, infoWindow: InfoWindow(title: 'المطعم')),
                const Marker(markerId: MarkerId('customer'), position: _customerLoc, infoWindow: InfoWindow(title: 'موقعك')),
                const Marker(
                  markerId: MarkerId('driver'), 
                  position: _driverLoc, 
                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                  infoWindow: InfoWindow(title: 'المندوب (أحمد)'),
                ),
              },
            ),
          ),

          // 2. بطاقة معلومات الوصول
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('وقت الوصول التقريبي', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    Text('12 دقيقة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {}, // اتصال مباشر
                  icon: const Icon(Icons.phone),
                  label: const Text('اتصل بالمندوب'),
                )
              ],
            ),
          ),

          // 3. تفاصيل المندوب والمركبة (التي صممناها سابقاً)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('معلومات المندوب والمركبة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person)),
                  title: Text('أحمد محمد الشهري'),
                  subtitle: Text('تويوتا كامري | أ ب ج 1234'),
                ),
                const Divider(),
                const Text('تفاصيل الشحنة', style: TextStyle(fontWeight: FontWeight.bold)),
                const Text('• وجبة ليدر عائلية\n• 2 بطاطس كبير'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}