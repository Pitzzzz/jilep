import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart'; // Memanggil halaman login sebagai layar pertama

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parkify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Tema dikembalikan ke warna Biru sesuai kesepakatan
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2196F3)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        fontFamily: 'Roboto',
      ),
      // Mengatur agar aplikasi langsung membuka layar Login saat dijalankan
      home: const LoginScreen(),
    );
  }
}
