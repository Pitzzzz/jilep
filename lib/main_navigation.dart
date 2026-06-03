import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart'; // Kita akan buat ini nanti untuk "Riwayat/Peta"
import 'screens/detail_screen.dart'; // Nanti kita ubah jadi favorites_screen
import 'screens/profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Daftar layar yang akan ditampilkan sesuai tab yang dipilih
  final List<Widget> _pages = [
    const HomeScreen(),
    const MapScreen(), // Tab 1: Peta / Riwayat (sesuaikan dengan kebutuhanmu nanti)
    const DetailScreen(), // Tab 2: Favorit (sementara pakai DetailScreen)
    const ProfileScreen(), // Tab 3: Profil
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF2196F3), // Warna Biru
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.calendar_today_outlined,
            ), // Icon untuk Riwayat/Sedang Disewa
            activeIcon: Icon(Icons.calendar_today),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
