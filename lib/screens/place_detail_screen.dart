import 'package:flutter/material.dart';

class PlaceDetailScreen extends StatelessWidget {
  const PlaceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF2563EB); // Modern Tech Blue
    final Color textDark = const Color(0xFF0F172A);
    final Color textLight = const Color(0xFF64748B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: textDark,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Detail Lokasi',
          style: TextStyle(
            color: textDark,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Header
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://via.placeholder.com/400x200',
                      ), // Nanti ganti dengan gambar asli
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Tombol Panah (Slider)
                Positioned(
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: textDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 2. Judul dan Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cafe Hugo',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFF59E0B),
                      size: 22,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '5.0',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 3. Lokasi
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 18, color: primaryColor),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Jalan Sancang, Bogor, Jawa Barat',
                    style: TextStyle(fontSize: 13, color: textLight),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 4. Deskripsi
            Text(
              'Deskripsi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Cafe Hugo hadir sebagai destinasi yang memadukan kenyamanan suasana homey dengan estetika interior modern yang instagramable, menjadikannya pilihan ideal baik untuk bersantai maupun bekerja secara remote.',
              style: TextStyle(fontSize: 13, color: textLight, height: 1.5),
            ),
            const SizedBox(height: 24),

            // 5. Fasilitas
            Text(
              'Fasilitas',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildFacilityItem(
                        Icons.wc_rounded,
                        'Toilet',
                        textLight,
                        primaryColor,
                      ),
                      const SizedBox(height: 12),
                      _buildFacilityItem(
                        Icons.mosque_rounded,
                        'Musholla',
                        textLight,
                        primaryColor,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      _buildFacilityItem(
                        Icons.two_wheeler_rounded,
                        'Parkir Motor',
                        textLight,
                        primaryColor,
                      ),
                      const SizedBox(height: 12),
                      _buildFacilityItem(
                        Icons.wifi_rounded,
                        'Wi-fi',
                        textLight,
                        primaryColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 6. Review
            Text(
              'Review',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '5.0',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                Text(
                  '/5.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: textLight,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '102 Rating  •  24 Ulasan',
                  style: TextStyle(fontSize: 12, color: textLight),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: List.generate(
                5,
                (index) => const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(
                    Icons.star_rounded,
                    color: Color(0xFFF59E0B),
                    size: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Placeholder Kotak Review Ulasan
            Row(
              children: [
                _buildReviewCardPlaceholder(),
                const SizedBox(width: 12),
                _buildReviewCardPlaceholder(),
              ],
            ),
            const SizedBox(height: 24),

            // Tombol Lihat Semua Ulasan
            SizedBox(
              width: double.infinity,
              height: 45,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Lihat semua ulasan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 100,
            ), // Memberi ruang agar tidak tertutup bottom bar
          ],
        ),
      ),

      // 7. Bottom Navigation (Action Buttons)
      // Diletakkan di bottomNavigationBar agar posisinya sticky/menempel di bawah saat di-scroll
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: primaryColor, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Chat Owner',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Pilih Jadwal',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kecil pembantu untuk list fasilitas
  Widget _buildFacilityItem(
    IconData icon,
    String label,
    Color textColor,
    Color iconColor,
  ) {
    return Row(
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 13, color: textColor)),
      ],
    );
  }

  // Widget kecil pembantu untuk kotak review
  Widget _buildReviewCardPlaceholder() {
    return Expanded(
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
      ),
    );
  }
}
