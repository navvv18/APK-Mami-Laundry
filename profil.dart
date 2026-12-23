import 'package:flutter/material.dart';
import 'riwayat.dart';
import 'edit_profil.dart';
import 'pengaturan.dart';
import 'bantuan.dart';
import 'screens/home_screen.dart';
import 'screens/pilihlayanan.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FB),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 3,
              width: double.infinity,
              color: const Color(0xFF78A9DC),
            ),

            Container(
              height: 108,
              width: double.infinity,
              color: const Color(0xFF0C2E4F),
              child: Row(
                children: [
                  const SizedBox(width: 28),

                  SizedBox(
                    width: 38,
                    height: 45,
                    child: const Icon(
                      Icons.person,
                      color: Color(0xFFD0D0D0),
                      size: 43,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Azka Ahmad Irfani',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        'Azkawhoshsh@email.com',
                        style: TextStyle(
                          color: Color(0xFF6196C8),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 30,
                    left: 9,
                    right: 9,
                    bottom: 25,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 103,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 17,
                          vertical: 11,
                        ),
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
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.phone,
                                  color: Color(0xFF5B8DEF),
                                  size: 17,
                                ),
                                const SizedBox(width: 13),
                                const Text(
                                  '0838-3323-5589',
                                  style: TextStyle(
                                    color: Color(0xFF888888),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: Color(0xFF5B8DEF),
                                  size: 18,
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Jl.Merdeka No.12,Karawang',
                                  style: TextStyle(
                                    color: Color(0xFF888888),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const EditProfilPage(),
                            ),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFCFD),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x30000000),
                                blurRadius: 3,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.edit,
                                color: Color(0xFF666666),
                                size: 18,
                              ),
                              SizedBox(width: 7),
                              Text(
                                'Edit Profil',
                                style: TextStyle(
                                  color: Color(0xFF111111),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'LAINNYA',
                          style: TextStyle(
                            color: Color(0xFF999999),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Container(
                        width: double.infinity,
                        height: 135,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 17,
                          vertical: 4,
                        ),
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
                        child: Column(
                          children: [
                            _menuItem(
                              icon: Icons.wb_sunny_outlined,
                              title: 'Pengaturan',
                              color: const Color(0xFF222222),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PengaturanPage(),
                                  ),
                                );
                              },
                            ),

                            Container(
                              height: 1,
                              color: const Color(0xFF555555),
                            ),

                            _menuItem(
                              icon: Icons.help_outline,
                              title: 'Bantuan',
                              color: const Color(0xFF222222),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const BantuanPage(),
                                  ),
                                );
                              },
                            ),

                            Container(
                              height: 1,
                              color: const Color(0xFF555555),
                            ),

                            _menuItem(
                              icon: Icons.logout,
                              title: 'Logout',
                              color: const Color(0xFFE04C3C),
                              onTap: () {
                                _showLogoutDialog();
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            _bottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Icon(
              icon,
              color: title == 'Logout'
                  ? const Color(0xFFE04C3C)
                  : const Color(0xFF777777),
              size: 19,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            if (title != 'Logout')
              const Text(
                '>',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Apakah kamu yakin ingin keluar?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  Widget _bottomNavigation() {
    return Container(
      height: 67,
      width: double.infinity,
      color: const Color(0xFFFFFEFF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // HOME
          _navItem(
            icon: Icons.home,
            label: 'home',
            selected: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeScreen(),
                ),
              );
            },
          ),

          // PESANAN
          _navItem(
            icon: Icons.handyman,
            label: 'pesanan',
            selected: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PilihLayanan(),
                ),
              );
            },
          ),

          // RIWAYAT
          _navItem(
            icon: Icons.access_time,
            label: 'riwayat',
            selected: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RiwayatPage(),
                ),
              );
            },
          ),

          // PROFIL
          _navItem(
            icon: Icons.person,
            label: 'profil',
            selected: true,
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool selected,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 55,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected
                  ? const Color(0xFF2739FF)
                  : const Color(0xFFC5C5C5),
            ),

            const SizedBox(height: 3),

            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: selected
                    ? const Color(0xFF2222FF)
                    : const Color(0xFFBDBDBD),
              ),
            ),
          ],
        ),
      ),
    );
  }
}