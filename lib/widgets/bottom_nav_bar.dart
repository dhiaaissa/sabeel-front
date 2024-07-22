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
      selectedItemColor: const Color.fromARGB(255, 179, 54, 168),
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      selectedIconTheme:
          const IconThemeData(size: 30, color: Color.fromARGB(255, 179, 54, 168)),
      unselectedIconTheme: const IconThemeData(size: 24, color: Colors.grey),
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
      onTap: onTap,
    );
  }
}
