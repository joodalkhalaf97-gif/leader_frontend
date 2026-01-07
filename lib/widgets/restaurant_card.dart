import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class RestaurantCard extends StatelessWidget {
  final String restaurant;
  final CartService cartService;

  const RestaurantCard({
    super.key,
    required this.restaurant,
    required this.cartService,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(restaurant),
        trailing: IconButton(
          icon: const Icon(Icons.add_shopping_cart),
          onPressed: () {
            cartService.addToCart(restaurant);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$restaurant أضيفت للعربة')),
            );
          },
        ),
      ),
    );
  }
}
