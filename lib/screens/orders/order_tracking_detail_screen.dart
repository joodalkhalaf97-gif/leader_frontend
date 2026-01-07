import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
// هذا هو السطر الوحيد الصحيح لاستيراد الإحداثيات
import 'package:latlong2/latlong2.dart'; 

class OrderTrackingDetailScreen extends StatelessWidget {
  const OrderTrackingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تعريف الإحداثيات
    final LatLng driverPos = const LatLng(24.9668, 41.2000);
    final LatLng customerPos = const LatLng(24.9700, 41.2100);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبع الطلب'),
        centerTitle: true,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: driverPos,
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: driverPos,
                width: 40,
                height: 40,
                child: const Icon(Icons.directions_car, color: Colors.blue, size: 40),
              ),
              Marker(
                point: customerPos,
                width: 40,
                height: 40,
                child: const Icon(Icons.location_on, color: Colors.red, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}