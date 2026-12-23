import 'package:flutter/material.dart';
import 'profil.dart';
import 'screens/home_screen.dart';
import 'screens/pilihlayanan.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  String filter = 'Semua';

  final List<Map<String, dynamic>> transaksi = [
    {
      'nomor': '#ML-20841',
      'status': 'Diproses',
      'nama': 'Cuci + Setrika',
      'tanggal': '10 Agu 2026',
      'harga': 'Rp 30.000',
      'statusColor': Color(0xFFFFC875),
      'statusTextColor': Color(0xFFDC851B),
    },
    {
      'nomor': '#ML-20842',
      'status': 'Selesai',
      'nama': 'Laundry Express',
      'tanggal': '8 Agu 2026',
      'harga': 'Rp 60.000',
      'statusColor': Color(0xFF8BE3C5),
      'statusTextColor': Color(0xFF28AE82),
    },
    {
      'nomor': '#ML-20843',
      'status': 'Selesai',
      'nama': 'Laundry Sepatu',
      'tanggal': '03 Agu 2026',
      'harga': 'Rp 25.000',
      'statusColor': Color(0xFF8BE3C5),
      'statusTextColor': Color(0xFF28AE82),
    },
    {
      'nomor': '#ML-20844',
      'status': 'Selesai',
      'nama': 'Cuci Kering',
      'tanggal': '29 Jul 2026',
      'harga': 'Rp 28.000',
      'statusColor': Color(0xFF8BE3C5),
      'statusTextColor': Color(0xFF28AE82),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> transaksiTampil =
        filter == 'Semua'
            ? transaksi
            : transaksi
                .where((item) => item['status'] == filter)
                .toList();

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
                'Riwayat Transaksi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ISI
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 17),

                    // FILTER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          _filterButton(
                            'Semua',
                            filter == 'Semua',
                          ),
                          _filterButton(
                            'Diproses',
                            filter == 'Diproses',
                          ),
                          _filterButton(
                            'Selesai',
                            filter == 'Selesai',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // DATA TRANSAKSI
                    if (transaksiTampil.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.receipt_long_outlined,
                              size: 50,
                              color: Color(0xFFBDBDBD),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Belum ada transaksi $filter',
                              style: const TextStyle(
                                color: Color(0xFF888888),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ...List.generate(
                        transaksiTampil.length,
                        (index) {
                          final item = transaksiTampil[index];

                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index ==
                                      transaksiTampil.length - 1
                                  ? 0
                                  : 17,
                            ),
                            child: _transaksiCard(
                              nomor: item['nomor'],
                              status: item['status'],
                              nama: item['nama'],
                              tanggal: item['tanggal'],
                              harga: item['harga'],
                              statusColor: item['statusColor'],
                              statusTextColor:
                                  item['statusTextColor'],
                            ),
                          );
                        },
                      ),

                    const SizedBox(height: 44),
                  ],
                ),
              ),
            ),

            // BOTTOM NAVIGATION
            _bottomNavigation(),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // FILTER BUTTON
  // =====================================================

  Widget _filterButton(
    String text,
    bool selected,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          filter = text;
        });
      },
      child: Container(
        height: 22,
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF0C2E4F)
              : const Color(0xFFFFFEFF),
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF23598D),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // KARTU TRANSAKSI
  // =====================================================

  Widget _transaksiCard({
    required String nomor,
    required String status,
    required String nama,
    required String tanggal,
    required String harga,
    required Color statusColor,
    required Color statusTextColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
      ),
      width: double.infinity,
      height: 89,
      padding: const EdgeInsets.fromLTRB(
        9,
        7,
        8,
        8,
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
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                nomor,
                style: const TextStyle(
                  color: Color(0xFF929292),
                  fontSize: 12,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius:
                      BorderRadius.circular(15),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusTextColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            nama,
            style: const TextStyle(
              color: Color(0xFF242424),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const Spacer(),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tanggal,
                style: const TextStyle(
                  color: Color(0xFF202020),
                  fontSize: 12,
                ),
              ),
              Text(
                harga,
                style: const TextStyle(
                  color: Color(0xFF202020),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =====================================================
  // BOTTOM NAVIGATION
  // =====================================================

  Widget _bottomNavigation() {
    return Container(
      height: 67,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFFFFEFF),
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            icon: Icons.home,
            label: 'home',
            selected: false,
          ),

          _navItem(
            icon: Icons.handyman,
            label: 'pesanan',
            selected: false,
          ),

          _navItem(
            icon: Icons.access_time,
            label: 'riwayat',
            selected: true,
          ),

          _navItem(
            icon: Icons.person,
            label: 'profil',
            selected: false,
          ),
        ],
      ),
    );
  }

  // =====================================================
  // NAV ITEM
  // =====================================================

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool selected,
  }) {
    return GestureDetector(
      onTap: () {
        // HOME
        if (label == 'home') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
          );
        }

        // PESANAN
        if (label == 'pesanan') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PilihLayanan(),
            ),
          );
        }

        // PROFIL
        if (label == 'profil') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProfilPage(),
            ),
          );
        }
      },

      child: SizedBox(
        width: 55,
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: selected
                  ? const Color(0xFF3478F6)
                  : const Color(0xFF777777),
              size: 24,
            ),

            const SizedBox(height: 3),

            Text(
              label,
              style: TextStyle(
                color: selected
                    ? const Color(0xFF3478F6)
                    : const Color(0xFF777777),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}