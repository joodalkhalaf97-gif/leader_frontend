import 'menu_item.dart';

class Restaurant {
  final String name;
  final String image;
  final String category;
  final String time;
  final double rating;
  final List<MenuItem> menu;

  Restaurant({
    required this.name,
    required this.image,
    required this.category,
    required this.time,
    required this.rating,
    required this.menu,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      time: json['time'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      menu: (json['menu'] as List<dynamic>? ?? [])
          .map((item) => MenuItem.fromJson(item))
          .toList(),
    );
  }
}
