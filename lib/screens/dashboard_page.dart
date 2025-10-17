import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Halo Nafisya Yagtias',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Mau bikin dessert apa hari ini?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(
                        Icons.notifications_none_rounded,
                        size: 28,
                        color: Colors.black87,
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Kotak pencarian
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Cari Resep dan Chef Dessertify',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Daftar kategori "Dessert Story"
              const Text(
                'Dessert Story',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    dessertStoryItem('assets/foto/cookies.jpg', 'Cookies'),
                    dessertStoryItem('assets/foto/redvelvet.jpg', 'Red Velvet'),
                    dessertStoryItem('assets/foto/croissant.jpg', 'Croissant'),
                    dessertStoryItem('assets/foto/icecream.jpg', 'Ice Cream'),
                    dessertStoryItem(
                      'assets/foto/cheesecake.jpg',
                      'Cheesecake',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Bagian dessert populer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Dessert Populer Antigagal',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: Colors.pinkAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Daftar dessert populer
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    popularDessertCard(
                      context,
                      'assets/foto/redvelvet.jpg',
                      'Red Velvet Cake',
                      'Tiara',
                      4.9,
                      '45 mnt',
                    ),
                    popularDessertCard(
                      context,
                      'assets/foto/cookies.jpg',
                      'Choco Chip Cookies',
                      'picayaa',
                      4.8,
                      '25 mnt',
                    ),
                    popularDessertCard(
                      context,
                      'assets/foto/icecream.jpg',
                      'Strawberry Ice Cream',
                      'chicy',
                      4.7,
                      '30 mnt',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Bagian dessert terbaru
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Dessert Terbaru Hari Ini',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: Colors.pinkAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Grid daftar dessert baru
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.72,
                children: [
                  newDessertCard(
                    'assets/foto/cheesecake.jpg',
                    'Cheesecake',
                    'Dessertify Official',
                    5.0,
                    '20 mnt',
                  ),
                  newDessertCard(
                    'assets/foto/croissant.jpg',
                    'Croissant',
                    'Dessertify Official',
                    4.9,
                    '15 mnt',
                  ),
                  newDessertCard(
                    'assets/foto/cookies.jpg',
                    'Soft Cookies',
                    'Dessertify Official',
                    4.8,
                    '10 mnt',
                  ),
                  newDessertCard(
                    'assets/foto/mocha_icecream.jpg',
                    'Mocha Ice Cream',
                    'Dessertify Official',
                    4.7,
                    '25 mnt',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // Navigasi bawah
      bottomNavigationBar: CustomBottomNav(
        currentIndex: 0, // Menandai tab Home aktif
        onTap: (index) {
          // Pindah ke profil jika tab Profil diklik
          if (index == 2) {
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
      ),
    );
  }

  // Widget untuk item kategori story
  static Widget dessertStoryItem(String imagePath, String title) {
    return Padding(
      padding: const EdgeInsets.only(right: 14.0),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.pinkAccent, width: 2),
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  // Widget kartu dessert populer
  static Widget popularDessertCard(
    BuildContext context,
    String img,
    String title,
    String creator,
    double rating,
    String time,
  ) {
    return GestureDetector(
      onTap: () {
        // Hanya "Choco Chip Cookies" yang bisa membuka halaman khusus
        if (title == 'Choco Chip Cookies') {
          Navigator.pushNamed(context, '/choco_chip');
        }
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: Image.asset(
                img,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    creator,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.orangeAccent,
                          ),
                          const SizedBox(width: 3),
                          Text(rating.toString()),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 3),
                          Text(time),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kartu dessert terbaru
  static Widget newDessertCard(
    String img,
    String title,
    String creator,
    double rating,
    String time,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              img,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  creator,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      size: 14,
                      color: Colors.orangeAccent,
                    ),
                    const SizedBox(width: 4),
                    Text(rating.toString()),
                    const SizedBox(width: 10),
                    const Icon(Icons.access_time, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(time),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
