import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // الشاشة الرئيسية التي تجمع الأقسام

void main() {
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
        primaryColor: const Color(0xFF0D47A1),
        useMaterial3: true,
      ),
      home: const HomeScreen(), // العودة مباشرة للشاشة الرئيسية كما في الكوميتات الأولى
    );
  }
}