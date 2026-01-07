// lib/widgets/bottom_nav.dart
import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final String activeTab;
  final Function(String) onTabSelected;

  const BottomNav({required this.activeTab, required this.onTabSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _tabIndex(),
      onTap: (index) => onTabSelected(_indexToTab(index)),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: "طلباتي"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "حسابي"),
      ],
    );
  }

  int _tabIndex() {
    switch (activeTab) {
      case 'home':
        return 0;
      case 'orders':
        return 1;
      case 'profile':
        return 2;
      default:
        return 0;
    }
  }

  String _indexToTab(int index) {
    switch (index) {
      case 0:
        return 'home';
      case 1:
        return 'orders';
      case 2:
        return 'profile';
      default:
        return 'home';
    }
  }
}
