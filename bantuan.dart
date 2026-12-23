import 'package:flutter/material.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C2E4F),
        foregroundColor: Colors.white,
        title: const Text(
          'Bantuan',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          const Padding(
            padding: EdgeInsets.only(
              left: 5,
              top: 5,
              bottom: 10,
            ),
            child: Text(
              'Pertanyaan Umum',
              style: TextStyle(
                color: Color(0xFF999999),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          _pertanyaan(
            'Bagaimana cara melakukan pembayaran?',
            'Pilih layanan laundry yang ingin digunakan, kemudian lanjutkan ke halaman pembayaran dan pilih metode pembayaran yang tersedia.',
          ),

          _pertanyaan(
            'Bagaimana melihat riwayat transaksi?',
            'Buka menu Riwayat pada bagian navigasi bawah untuk melihat daftar transaksi laundry.',
          ),

          _pertanyaan(
            'Bagaimana cara mengubah profil?',
            'Buka halaman Profil kemudian tekan tombol Edit Profil. Setelah selesai mengubah data, tekan tombol Simpan.',
          ),

          _pertanyaan(
            'Bagaimana jika pesanan saya bermasalah?',
            'Periksa kembali informasi pesanan. Jika masih mengalami masalah, hubungi pihak Mami Laundry untuk mendapatkan bantuan.',
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCFD),
              borderRadius: BorderRadius.circular(11),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x30000000),
                  blurRadius: 3,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.support_agent,
                  size: 40,
                  color: Color(0xFF5B8DEF),
                ),

                SizedBox(height: 10),

                Text(
                  'Butuh Bantuan?',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Hubungi pihak Mami Laundry jika membutuhkan bantuan lebih lanjut.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pertanyaan(
    String pertanyaan,
    String jawaban,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCFD),
        borderRadius: BorderRadius.circular(11),
        boxShadow: const [
          BoxShadow(
            color: Color(0x30000000),
            blurRadius: 3,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ExpansionTile(
        iconColor: const Color(0xFF5B8DEF),
        collapsedIconColor: const Color(0xFF777777),
        title: Text(
          pertanyaan,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              0,
              16,
              15,
            ),
            child: Text(
              jawaban,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF777777),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}