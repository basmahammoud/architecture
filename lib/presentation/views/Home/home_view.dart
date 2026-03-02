import 'package:flutter/material.dart';

import '../../widgets/curved_navigation_bar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const Center(child: Text("الرئيسية", style: TextStyle(fontSize: 24))),
    const Center(child: Text("الإشعارات", style: TextStyle(fontSize: 24))),
    const Center(child: Text("الإعدادات", style: TextStyle(fontSize: 24))),
  ];

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(),
    );
  }
}
