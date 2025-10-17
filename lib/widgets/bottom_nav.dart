import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  // Menyimpan indeks menu yang sedang aktif
  final int currentIndex;

  // Fungsi yang dijalankan saat salah satu menu ditekan
  final Function(int) onTap;

  // Konstruktor untuk menerima data currentIndex dan onTap dari luar
  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex, // Menentukan menu mana yang sedang aktif
      onTap: (index) => onTap(index), // Menangani event saat menu diklik
      type:
          BottomNavigationBarType.fixed, // Menampilkan semua item secara tetap
      selectedItemColor: Colors.pinkAccent, // Warna item yang aktif
      unselectedItemColor: Colors.grey, // Warna item yang tidak aktif
      items: const [
        // Halaman utama (Home)
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),

        // Halaman kreasi resep pengguna
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt_rounded),
          label: 'Kreasiku',
        ),

        // Halaman profil pengguna
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: 'Profil',
        ),
      ],
    );
  }
}
