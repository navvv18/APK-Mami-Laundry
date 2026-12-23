import 'package:flutter/material.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  bool notifikasi = true;
  bool pengingatPesanan = true;

  String bahasa = 'Bahasa Indonesia';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FB),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0C2E4F),
        foregroundColor: Colors.white,
        title: const Text(
          'Pengaturan',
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
              'Pengaturan',
              style: TextStyle(
                color: Color(0xFF999999),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // =========================
          // PENGATURAN NOTIFIKASI
          // =========================
          Container(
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
                SwitchListTile(
                  activeColor: const Color(0xFF5B8DEF),
                  title: const Text(
                    'Notifikasi',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Aktifkan notifikasi aplikasi',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                  value: notifikasi,
                  onChanged: (value) {
                    setState(() {
                      notifikasi = value;
                    });
                  },
                ),

                Container(
                  height: 1,
                  color: const Color(0xFFE5E5E5),
                ),

                SwitchListTile(
                  activeColor: const Color(0xFF5B8DEF),
                  title: const Text(
                    'Pengingat Pesanan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Dapatkan pengingat status laundry',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                  value: pengingatPesanan,
                  onChanged: (value) {
                    setState(() {
                      pengingatPesanan = value;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // =========================
          // INFORMASI
          // =========================
          const Padding(
            padding: EdgeInsets.only(
              left: 5,
              bottom: 10,
            ),
            child: Text(
              'Informasi',
              style: TextStyle(
                color: Color(0xFF999999),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Container(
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
                // =========================
                // BAHASA
                // =========================
                ListTile(
                  leading: const Icon(
                    Icons.language,
                    color: Color(0xFF777777),
                  ),
                  title: const Text(
                    'Bahasa',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    bahasa,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () {
                    _pilihBahasa();
                  },
                ),

                Container(
                  height: 1,
                  color: const Color(0xFFE5E5E5),
                ),

                // =========================
                // TENTANG APLIKASI
                // =========================
                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: Color(0xFF777777),
                  ),
                  title: const Text(
                    'Tentang Aplikasi',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Mami Laundry',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () {
                    _tentangAplikasi();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // PILIH BAHASA
  // ==================================================
  void _pilihBahasa() {
    showDialog(
      context: context,
      builder: (context) {
        String pilihanSementara = bahasa;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Pilih Bahasa',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: const Text(
                      'Bahasa Indonesia',
                      style: TextStyle(fontSize: 14),
                    ),
                    value: 'Bahasa Indonesia',
                    groupValue: pilihanSementara,
                    activeColor: const Color(0xFF5B8DEF),
                    onChanged: (value) {
                      setDialogState(() {
                        pilihanSementara = value!;
                      });
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text(
                      'English',
                      style: TextStyle(fontSize: 14),
                    ),
                    value: 'English',
                    groupValue: pilihanSementara,
                    activeColor: const Color(0xFF5B8DEF),
                    onChanged: (value) {
                      setDialogState(() {
                        pilihanSementara = value!;
                      });
                    },
                  ),
                ],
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
                    setState(() {
                      bahasa = pilihanSementara;
                    });

                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Simpan',
                    style: TextStyle(
                      color: Color(0xFF5B8DEF),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==================================================
  // TENTANG APLIKASI
  // ==================================================
  void _tentangAplikasi() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.local_laundry_service,
                color: Color(0xFF5B8DEF),
              ),
              SizedBox(width: 10),
              Text(
                'Mami Laundry',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mami Laundry adalah aplikasi layanan laundry '
                'yang membantu pengguna melakukan pemesanan '
                'dan memantau status laundry dengan lebih mudah.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              SizedBox(height: 15),

              Text(
                'Versi 1.0.0',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF888888),
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Tutup',
                style: TextStyle(
                  color: Color(0xFF5B8DEF),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}