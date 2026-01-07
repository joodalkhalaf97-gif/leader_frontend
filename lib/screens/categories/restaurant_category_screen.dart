import 'package:flutter/material.dart';

class RestaurantCategoryScreen extends StatelessWidget {
  const RestaurantCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المطاعم')),
      body: Column(
        children: [
          // شريط بحث خاص بالمطاعم فقط
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'بحث في المطاعم فقط...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.restaurant)),
                title: Text('مطعم رقم ${index + 1}', textAlign: TextAlign.right),
                subtitle: const Text('مأكولات متنوعة', textAlign: TextAlign.right),
              ),
            ),
          ),
        ],
      ),
    );
  }
}