import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Accueil',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school),
          label: 'Programme',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment),
          label: 'Mission',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Paramètres',
        ),
      ],
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xFF6C33DB), // Primary color
      unselectedItemColor: const Color(0xff667085),
      backgroundColor: Colors.white,
      selectedIconTheme: const IconThemeData(size: 30, color: Color(0xFF6C33DB)), // Primary color
      unselectedIconTheme: const IconThemeData(size: 24, color: Color(0xff667085)),
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Color(0xFF6C33DB), // Primary color
      ),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.normal,
        color: Color(0xff667085),
      ),
      onTap: onTap,
    );
  }
}
