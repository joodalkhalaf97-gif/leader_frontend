import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as osm;

// قمنا بحذف استيراد google_maps_flutter لأنه غير مستخدم هنا (Unused import)

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // إضافة const هنا لتحسين الأداء بناءً على طلب المحلل
    const driverPos = osm.LatLng(24.9668, 41.2000);
    const customerPos = osm.LatLng(24.9700, 41.2100);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
      ),
      body: FlutterMap(
        options: const MapOptions(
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
              const Marker(
                point: driverPos,
                width: 80,
                height: 80,
                child: Icon(Icons.delivery_dining, color: Colors.blue, size: 40),
              ),
              const Marker(
                point: customerPos,
                width: 80,
                height: 80,
                child: Icon(Icons.location_on, color: Colors.red, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}