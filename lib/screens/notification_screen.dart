import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF2563EB); // Modern Tech Blue
    final Color textDark = const Color(0xFF0F172A);
    final Color textLight = const Color(0xFF64748B);

    // Data dummy untuk contoh notifikasi
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Booking Berhasil! 🎉',
        'message':
            'Pembayaran untuk Cafe Hagu telah berhasil. Tunjukkan barcode saat kedatangan.',
        'time': 'Baru saja',
        'isRead': false,
        'icon': Icons.check_circle_outline_rounded,
        'color': Colors.green,
      },
      {
        'title': 'Promo Spesial Untukmu',
        'message':
            'Dapatkan diskon 20% untuk pemesanan Villa di area Puncak akhir pekan ini.',
        'time': '2 jam yang lalu',
        'isRead': false,
        'icon': Icons.percent_rounded,
        'color': primaryColor,
      },
      {
        'title': 'Pengingat Jadwal',
        'message':
            'Jangan lupa, booking di Kopi Daong dijadwalkan hari ini pukul 15:00.',
        'time': '1 hari yang lalu',
        'isRead': true,
        'icon': Icons.access_time_rounded,
        'color': Colors.orange,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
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
          'Notifikasi',
          style: TextStyle(
            color: textDark,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              // Border biru tipis kalau belum dibaca
              border: Border.all(
                color: notif['isRead']
                    ? Colors.grey.shade100
                    : primaryColor.withOpacity(0.3),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon melingkar
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: notif['color'].withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(notif['icon'], color: notif['color'], size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notif['title'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: textDark,
                              ),
                            ),
                          ),
                          // Indikator titik biru untuk pesan belum dibaca
                          if (!notif['isRead'])
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(left: 8),
                              decoration: BoxDecoration(
                                color: primaryColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notif['message'],
                        style: TextStyle(
                          fontSize: 13,
                          color: textLight,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        notif['time'],
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
