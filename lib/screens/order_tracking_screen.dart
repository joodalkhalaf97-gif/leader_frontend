import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LatLng restaurantLocation = LatLng(24.7136, 46.6753); // مثال: الرياض
    final LatLng driverLocation = LatLng(24.7200, 46.6800);
    final LatLng customerLocation = LatLng(24.7250, 46.6850);

    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبع الطلب'),
        centerTitle: true,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: restaurantLocation,
          initialZoom: 14,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.leader_frontend',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: restaurantLocation,
                width: 40,
                height: 40,
                child: const Icon(Icons.store, color: Colors.red, size: 40),
              ),
              Marker(
                point: driverLocation,
                width: 40,
                height: 40,
                child: const Icon(Icons.delivery_dining, color: Colors.blue, size: 40),
              ),
              Marker(
                point: customerLocation,
                width: 40,
                height: 40,
                child: const Icon(Icons.home, color: Colors.green, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
