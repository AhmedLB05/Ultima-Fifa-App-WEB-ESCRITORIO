import 'package:flutter/material.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Color(0xFF121212),
      selectedItemColor: Color(0xFF33FF00),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "EQUIPO"),
        BottomNavigationBarItem(icon: Icon(Icons.storefront), label: "TIENDA"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "PERFIL"),
      ],
    );
  }
}
