import 'package:flutter/material.dart';
import '../pembayaran.dart';

class DetailPesanan extends StatelessWidget {
  const DetailPesanan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xEEF5FC),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 115,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: const BoxDecoration(
                color: Color(0xFF0D3152),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                  ),

                  const SizedBox(width: 18),

                  const Text(
                    "Detail Pesanan",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // ISI
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // KARTU DETAIL
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "#ML-20841",
                                style: TextStyle(
                                  color: Color(0xFF9AAABD),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 9,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF2DA),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      color: Color(0xFFE5A33A),
                                      size: 17,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      "Diproses",
                                      style: TextStyle(
                                        color: Color(0xFFE5A33A),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          Divider(
                            color: Colors.grey.shade200,
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                child: _info(
                                  "Pelanggan",
                                  "Bintang\nRamadhan",
                                ),
                              ),
                              Expanded(
                                child: _info(
                                  "Layanan",
                                  "Cuci + Setrika",
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 22),

                          Row(
                            children: [
                              Expanded(
                                child: _info(
                                  "Berat",
                                  "4.0 kg",
                                ),
                              ),
                              Expanded(
                                child: _info(
                                  "Total",
                                  "Rp 40.000",
                                  blue: true,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 22),

                          Row(
                            children: [
                              Expanded(
                                child: _info(
                                  "Masuk",
                                  "12 Agu, 16.10",
                                ),
                              ),
                              Expanded(
                                child: _info(
                                  "Estimasi Selesai",
                                  "13 Agu, 18.00",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // JUDUL STATUS
                    const Text(
                      "STATUS PENGERJAAN",
                      style: TextStyle(
                        color: Color(0xFF94A5B7),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // TIMELINE
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        25,
                        20,
                        25,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Column(
                        children: [
                          _status(
                            Icons.check,
                            "Pesanan Diterima",
                            "12 Agu · 16.10",
                            active: true,
                          ),

                          _status(
                            Icons.check,
                            "Sedang Dicuci",
                            "12 Agu · 17.40",
                            active: true,
                          ),

                          _status(
                            Icons.circle,
                            "Sedang Dikeringkan",
                            "Berlangsung",
                            current: true,
                          ),

                          _status(
                            Icons.circle,
                            "Sedang Disetrika",
                            "Menunggu",
                          ),

                          _status(
                            Icons.circle,
                            "Siap Diambil / Diantar",
                            "Menunggu",
                          ),

                          _status(
                            Icons.circle,
                            "Selesai",
                            "Menunggu",
                            last: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // PEMBAYARAN
                    const Text(
                      "Pembayaran",
                      style: TextStyle(
                        color: Color(0xFF153A5C),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Pembayaran",
                            style: TextStyle(
                              color: Color(0xFF8FA0B2),
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Rp 40.000",
                            style: TextStyle(
                              color: Color(0xFF3578E5),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // TOMBOL LANJUT KE PEMBAYARAN
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PembayaranPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3578E5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Lanjut ke Pembayaran",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET INFORMASI
  static Widget _info(
    String title,
    String value, {
    bool blue = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF9AAABD),
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          value,
          style: TextStyle(
            color: blue
                ? const Color(0xFF397BE5)
                : const Color(0xFF1D3852),
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // WIDGET STATUS TIMELINE
  static Widget _status(
    IconData icon,
    String title,
    String subtitle, {
    bool active = false,
    bool current = false,
    bool last = false,
  }) {
    Color circleColor;

    if (current) {
      circleColor = const Color(0xFFE7A437);
    } else if (active) {
      circleColor = const Color(0xFF367BE5);
    } else {
      circleColor = const Color(0xFFDCE7F2);
    }

    return SizedBox(
      height: 84,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 42,
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: circleColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: circleColor.withOpacity(0.25),
                        blurRadius: 2,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 16,
                  ),
                ),

                if (!last)
                  Expanded(
                    child: Container(
                      width: 3,
                      color: active || current
                          ? const Color(0xFF367BE5)
                          : const Color(0xFFDCE7F2),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF193751),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF9AAABD),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}