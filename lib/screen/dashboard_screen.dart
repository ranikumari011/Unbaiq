import 'package:flutter/material.dart';
import 'package:trion_global_ui/screen/home_screen.dart';

import 'profile_screen.dart';
import 'complaint_screen.dart';
import 'engineer_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ComplaintScreen(),
    EngineerListScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF3F4CAD),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color: _currentIndex == 0 ? const Color(0xFF3F4CAD) : Colors.grey,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/image/Book.png",
              height: 24,
              color: _currentIndex == 1 ? const Color(0xFF3F4CAD) : Colors.grey,
            ),
            label: "Complaint",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/image/Work.png",
              height: 24,
              color: _currentIndex == 2 ? const Color(0xFF3F4CAD) : Colors.grey,
            ),
            label: "Engineer",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/image/user.png",
              height: 24,
              color: _currentIndex == 3 ? const Color(0xFF3F4CAD) : Colors.grey,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
