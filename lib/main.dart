import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/dashboard_page.dart';
import 'screens/profile_page.dart';
import 'screens/choco_chip_page.dart';

// Fungsi utama untuk menjalankan aplikasi
void main() {
  runApp(const MyApp(key: Key('MyApp')));
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan label "debug" di pojok
      title: 'Dessertify',
      initialRoute: '/', // Halaman pertama yang dibuka saat aplikasi dijalankan
      routes: {
        '/': (context) => LoginPage(), // Halaman login
        '/dashboard': (context) =>
            const DashboardPage(), // Halaman utama (dashboard)
        '/profile': (context) => const ProfilePage(), // Halaman profil pengguna
        '/choco_chip': (context) =>
            const ChocoChipPage(), // Halaman resep Choco Chip Cookies
      },
    );
  }
}
