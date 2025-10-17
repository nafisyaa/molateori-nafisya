import 'package:flutter/material.dart';

class ChocoChipPage extends StatefulWidget {
  const ChocoChipPage({super.key});

  @override
  State<ChocoChipPage> createState() => _ChocoChipPageState();
}

class _ChocoChipPageState extends State<ChocoChipPage> {
  bool isSaved = false; // Status apakah resep sudah disimpan
  int userRating = 0; // Menyimpan nilai rating pengguna

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.brown[100],
        elevation: 0,
        title: const Text(
          "Choco Chip Cookies",
          style: TextStyle(color: Colors.brown, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.brown),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar utama resep
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/foto/cookies.jpg',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 14),

            // Informasi penulis dan rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Row(
                  children: [
                    Icon(Icons.account_circle, color: Colors.brown, size: 28),
                    SizedBox(width: 8),
                    Text(
                      "picayaa",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    SizedBox(width: 4),
                    Text("4.8"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Deskripsi resep
            const Text(
              "Halo sobat manis! Kali ini aku mau berbagi resep cookies cokelat klasik "
              "yang renyah di luar, lembut di dalam, dan penuh choco chip.",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 20),

            // Informasi umum resep
            const Text(
              "Informasi Resep",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _InfoItem(icon: Icons.timer, text: "25 menit"),
                _InfoItem(icon: Icons.people, text: "2 porsi"),
                _InfoItem(icon: Icons.attach_money, text: "Rp25.000"),
              ],
            ),

            const SizedBox(height: 25),

            // Daftar bahan
            const Text(
              "Bahan Utama",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const _BulletText("120 gr mentega lembut"),
            const _BulletText("100 gr gula palm"),
            const _BulletText("1 butir telur"),
            const _BulletText("1 sdt vanili bubuk"),
            const _BulletText("150 gr tepung terigu protein sedang"),
            const _BulletText("1/2 sdt baking soda"),
            const _BulletText("80 gr choco chip"),

            const SizedBox(height: 25),

            // Langkah pembuatan
            const Text(
              "Cara Membuat",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            const _StepItem(
              step: 1,
              text:
                  "Lelehkan mentega di wajan kecil dengan api kecil hingga cair, lalu diamkan sebentar agar hangat.",
              img: 'assets/foto/step1.jpg',
            ),
            const _StepItem(
              step: 2,
              text:
                  "Campurkan mentega leleh, gula palm, telur, dan vanili. Aduk hingga rata.",
              img: 'assets/foto/step2.jpg',
            ),
            const _StepItem(
              step: 3,
              text:
                  "Masukkan tepung dan baking soda, aduk perlahan hingga adonan bisa dipulung.",
              img: 'assets/foto/step3.jpg',
            ),
            const _StepItem(
              step: 4,
              text: "Tambahkan choco chip, aduk hingga merata.",
              img: 'assets/foto/step4.jpg',
            ),
            const _StepItem(
              step: 5,
              text:
                  "Ambil 1 sendok makan adonan, bulatkan dan pipihkan, lalu susun di loyang.",
              img: 'assets/foto/step5.jpg',
            ),
            const _StepItem(
              step: 6,
              text:
                  "Panggang di suhu 170°C selama 15–20 menit hingga pinggir kecokelatan.",
              img: 'assets/foto/step6.jpg',
            ),

            const SizedBox(height: 30),

            // Tombol aksi (simpan dan bagikan)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    // Menyimpan atau menghapus dari favorit
                    setState(() {
                      isSaved = !isSaved;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isSaved
                              ? "Resep disimpan ke favorit"
                              : "Resep dihapus dari favorit",
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.favorite,
                    color: isSaved ? Colors.red : Colors.grey,
                  ),
                  label: Text(
                    isSaved ? "Tersimpan" : "Simpan Resep",
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.black87, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                  ),
                ),

                // Tombol bagikan
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Fitur bagikan belum tersedia."),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.share, color: Colors.black87),
                  label: const Text(
                    "Bagikan",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.black87, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Bagian rating bintang
            const Text(
              "Beri Rating Resep Ini",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 10),

            // Tampilan bintang interaktif
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starIndex = index + 1;
                return IconButton(
                  icon: Icon(
                    Icons.star,
                    color: userRating >= starIndex
                        ? Colors.orange
                        : Colors.grey.shade400,
                    size: 30,
                  ),
                  onPressed: () {
                    // Mengubah rating saat bintang diklik
                    setState(() {
                      userRating = starIndex;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Kamu memberi rating $starIndex bintang ⭐",
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

// Komponen kecil untuk informasi resep
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.brown),
        const SizedBox(width: 5),
        Text(text),
      ],
    );
  }
}

// Komponen teks dengan bulet (•)
class _BulletText extends StatelessWidget {
  final String text;
  const _BulletText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("•  "),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

// Komponen untuk langkah pembuatan
class _StepItem extends StatelessWidget {
  final int step;
  final String text;
  final String img;

  const _StepItem({required this.step, required this.text, required this.img});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(img, height: 140, fit: BoxFit.cover),
          ),
          const SizedBox(height: 6),
          Text(
            "Step $step",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
          Text(text),
        ],
      ),
    );
  }
}
