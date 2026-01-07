import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/cart_service.dart';

void main() {
  runApp(const LeaderApp());
}

class LeaderApp extends StatelessWidget {
  const LeaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final CartService cartService = CartService();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ليدر',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Tajawal',
      ),

      // نقطة البداية
      initialRoute: '/',

      // تعريف الصفحات
      routes: {
        '/': (context) => HomeScreen(cartService: cartService),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
