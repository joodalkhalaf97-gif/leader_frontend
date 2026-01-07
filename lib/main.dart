import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LeaderApp());
}

class LeaderApp extends StatelessWidget {
  const LeaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leader Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // التطبيق يبدأ بالشاشة الرئيسية مباشرة
      home: const HomeScreen(),
    );
  }
}