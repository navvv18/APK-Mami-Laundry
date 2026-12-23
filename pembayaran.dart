import 'package:flutter/material.dart';
import 'riwayat.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  String metodePembayaran = 'Tunai';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FA),
      body: SafeArea(
        child: Column(
          children: [

            // =========================
            // GARIS ATAS
            // =========================
            Container(
              height: 5,
              width: double.infinity,
              color: const Color(0xFF0D2D4D),
            ),

            // =========================
            // HEADER
            // =========================
            Container(
              height: 70,
              width: double.infinity,
              color: const Color(0xFF0D2D4D),
              child: Row(
                children: [

                  const SizedBox(width: 19),

                  // TOMBOL KEMBALI
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF294968),
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: const Color(0xFF46627D),
                      ),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  const Text(
                    'Pembayaran',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // =========================
            // ISI
            // =========================
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 19,
                    vertical: 29,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // =========================
                      // RINGKASAN PESANAN
                      // =========================
                      const Text(
                        'RINGKASAN PESANAN',
                        style: TextStyle(
                          color: Color(0xFF929292),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 17),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(
                          15,
                          23,
                          19,
                          25,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFCFD),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x33000000),
                              blurRadius: 3,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [

                            // CUCI + SETRIKA
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'Cuci + setrika ( 3.0 kg )',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Rp 30.000',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 28),

                            // BIAYA ANTAR
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'Biaya Antar & Jemput',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Rp 5.000',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 22),

                            // GARIS PUTUS-PUTUS
                            Row(
                              children: List.generate(
                                32,
                                (index) {
                                  return Expanded(
                                    child: Container(
                                      height: 2,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      color: index.isEven
                                          ? const Color(0xFF5B8DEF)
                                          : Colors.transparent,
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 19),

                            // TOTAL
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'Total Pembayaran',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Rp 35.000',
                                  style: TextStyle(
                                    color: Color(0xFF3478F6),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // =========================
                      // PILIH METODE
                      // =========================
                      const Text(
                        'PILIH METODE PEMBAYARAN',
                        style: TextStyle(
                          color: Color(0xFF929292),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // TUNAI
                      _metodePembayaran(
                        icon: Icons.folder,
                        title: 'Tunai',
                        selected: metodePembayaran == 'Tunai',
                        onTap: () {
                          setState(() {
                            metodePembayaran = 'Tunai';
                          });
                        },
                      ),

                      const SizedBox(height: 25),

                      // TRANSFER BANK
                      _metodePembayaran(
                        icon: Icons.folder,
                        title: 'Transfer bank',
                        selected:
                            metodePembayaran == 'Transfer bank',
                        onTap: () {
                          setState(() {
                            metodePembayaran = 'Transfer bank';
                          });
                        },
                      ),

                      const SizedBox(height: 25),

                      // QRIS
                      _metodePembayaran(
                        qrisLogo: true,
                        title: 'QRIS',
                        selected: metodePembayaran == 'QRIS',
                        onTap: () {
                          setState(() {
                            metodePembayaran = 'QRIS';
                          });
                        },
                      ),

                      const SizedBox(height: 26),

                      // =========================
                      // BAYAR SEKARANG
                      // =========================
                      Center(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x40000000),
                                blurRadius: 7,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {

                              // PINDAH KE HALAMAN RIWAYAT
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RiwayatPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF3478F6),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(207, 55),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(11),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Bayar Sekarang',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // METODE PEMBAYARAN
  // =====================================================

  Widget _metodePembayaran({
    IconData? icon,
    bool qrisLogo = false,
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 72,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 29,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCFD),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 4,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [

            // ICON FOLDER
            if (icon != null)
              Icon(
                icon,
                color: const Color(0xFF9E9E9E),
                size: 32,
              ),

            // ICON QRIS
            if (qrisLogo)
              _qrisIcon(),

            if (icon != null || qrisLogo)
              const SizedBox(width: 15),

            // NAMA
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // CENTANG
            if (selected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF5B8DEF),
                size: 19,
              ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // ICON QRIS
  // =====================================================

  Widget _qrisIcon() {
    return SizedBox(
      width: 32,
      height: 32,
      child: CustomPaint(
        painter: _QRISPainter(),
      ),
    );
  }
}


// =======================================================
// PEMBUAT ICON QRIS
// =======================================================

class _QRISPainter extends CustomPainter {

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = const Color(0xFF9E9E9E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final double s = size.width;

    // KOTAK KIRI ATAS
    canvas.drawRect(
      Rect.fromLTWH(
        4,
        4,
        s * 0.27,
        s * 0.27,
      ),
      paint,
    );

    // KOTAK KANAN ATAS
    canvas.drawRect(
      Rect.fromLTWH(
        s * 0.55,
        4,
        s * 0.27,
        s * 0.27,
      ),
      paint,
    );

    // KOTAK KIRI BAWAH
    canvas.drawRect(
      Rect.fromLTWH(
        4,
        s * 0.55,
        s * 0.27,
        s * 0.27,
      ),
      paint,
    );

    // POLA QR KANAN BAWAH
    canvas.drawLine(
      Offset(s * 0.58, s * 0.58),
      Offset(s * 0.82, s * 0.82),
      paint,
    );

    canvas.drawLine(
      Offset(s * 0.82, s * 0.58),
      Offset(s * 0.58, s * 0.82),
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant CustomPainter oldDelegate,
  ) {
    return false;
  }
}