import 'package:flutter/material.dart';

import '../home/home_screen.dart';
import '../inventory/inventory_screen.dart';
import '../activity/activity_screen.dart';
import '../profile/profile_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {

  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const InventoryScreen(),
    const ActivityScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: _screens[_selectedIndex],

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(40),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            _buildNavItem(Icons.home_rounded, 0),
            _buildNavItem(Icons.inventory_2_rounded, 1),
            _buildNavItem(Icons.history_rounded, 2),
            _buildNavItem(Icons.person_rounded, 3),

          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {

    final bool isActive = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFC3E62B)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Icon(
          icon,
          color: isActive
              ? Colors.black
              : Colors.grey,
        ),
      ),
    );
  }
}