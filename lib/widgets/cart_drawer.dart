import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class CartDrawer extends StatelessWidget {
  final CartService cartService;
  final VoidCallback? onClose; // ✅ أضف هذا

  const CartDrawer({
    Key? key,
    required this.cartService,
    this.onClose, // ✅ أضف هذا
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = cartService.cartItems;

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Cart'),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: onClose, // ✅ استخدم الـ callback هنا
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: cart
                  .map((item) => ListTile(
                        title: Text(item.name),
                        subtitle: Text('${item.price}'),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
