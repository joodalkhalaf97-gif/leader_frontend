import 'package:flutter/material.dart';
import 'restaurant_category_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'title': 'المطاعم', 'icon': Icons.restaurant, 'color': Colors.orange},
      {'title': 'الصيدليات', 'icon': Icons.local_pharmacy, 'color': Colors.green},
      {'title': 'السوبر ماركت', 'icon': Icons.shopping_cart, 'color': Colors.blue},
      {'title': 'المخابز', 'icon': Icons.bakery_dining, 'color': Colors.brown},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الأقسام'), centerTitle: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              if (categories[index]['title'] == 'المطاعم') {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const RestaurantCategoryScreen()));
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(categories[index]['icon'], size: 45, color: categories[index]['color']),
                  const SizedBox(height: 10),
                  Text(categories[index]['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}