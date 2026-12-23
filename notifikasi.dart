import 'package:flutter/material.dart';

class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FB),
      body: SafeArea(
        child: Column(
          children: [
            // GARIS ATAS
            Container(
              height: 3,
              width: double.infinity,
              color: const Color(0xFF78A9DC),
            ),

            // HEADER
            Container(
              height: 64,
              width: double.infinity,
              color: const Color(0xFF0C2E4F),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 27),
              child: const Text(
                'Notifikasi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ISI NOTIFIKASI
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 17),

                    _notificationCard(
                      icon: Icons.local_laundry_service,
                      iconColor: const Color(0xFF6EB5FF),
                      title: 'Pesanan sedang diproses',
                      message:
                          'Pesanan #ML-20841 sedang dalam proses pencucian.',
                      time: '10 menit yang lalu',
                    ),

                    const SizedBox(height: 17),

                    _notificationCard(
                      icon: Icons.check_circle,
                      iconColor: const Color(0xFF28AE82),
                      title: 'Pesanan selesai',
                      message:
                          'Pesanan #ML-20842 sudah selesai dan siap diambil.',
                      time: '1 jam yang lalu',
                    ),

                    const SizedBox(height: 17),

                    _notificationCard(
                      icon: Icons.local_offer,
                      iconColor: const Color(0xFFE69100),
                      title: 'Promo pelanggan baru',
                      message:
                          'Dapatkan diskon 20% untuk pesanan pertamamu.',
                      time: '2 jam yang lalu',
                    ),

                    const SizedBox(height: 17),

                    _notificationCard(
                      icon: Icons.info_outline,
                      iconColor: const Color(0xFF3478F6),
                      title: 'Informasi Mami Laundry',
                      message:
                          'Terima kasih sudah menggunakan layanan Mami Laundry.',
                      time: 'Kemarin',
                    ),

                    const SizedBox(height: 44),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _notificationCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        12,
        10,
        12,
        10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCFD),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x30000000),
            blurRadius: 3,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ICON
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 23,
            ),
          ),

          const SizedBox(width: 12),

          // ISI NOTIFIKASI
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF242424),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  message,
                  style: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF929292),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          // TANDA BELUM DIBACA
          Container(
            width: 7,
            height: 7,
            margin: const EdgeInsets.only(
              top: 3,
              left: 5,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF3478F6),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}