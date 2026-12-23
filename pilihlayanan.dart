import 'package:flutter/material.dart';
import '../models/layanan.dart';
import '../widgets/layanancard.dart';

class PilihLayanan extends StatelessWidget {
  const PilihLayanan({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Layanan> daftarLayanan = [
      Layanan(
        nama: "Cuci Kering",
        deskripsi: "Cuci & bilas tanpa setrika • +24 jam",
        harga: "Rp 7.000 / kg",
        icon: "cuci",
      ),

      Layanan(
        nama: "Cuci + Setrika",
        deskripsi: "Cuci, kering, dan rapi disetrika • +36 jam",
        harga: "Rp 10.000 / kg",
        icon: "setrika",
      ),

      Layanan(
        nama: "Setrika Saja",
        deskripsi: "Pakaian sudah bersih, tinggal disetrika • +12 jam",
        harga: "Rp 6.000 / kg",
        icon: "setrika_saja",
      ),

      Layanan(
        nama: "Laundry Express",
        deskripsi: "Selesai kilat, siap dipakai • +6 jam",
        harga: "Rp 15.000 / kg",
        icon: "express",
      ),

      Layanan(
        nama: "Bed Cover",
        deskripsi: "Selimut & sprei besar • +48 jam",
        harga: "Rp 35.000",
        icon: "bed",
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF5F8FC),

      // NAVBAR
      appBar: AppBar(
        backgroundColor: const Color(0xff12395D),
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 22,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Pilih Layanan",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // DAFTAR LAYANAN
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarLayanan.length,
        itemBuilder: (context, index) {
          return LayananCard(
            layanan: daftarLayanan[index],
          );
        },
      ),
    );
  }
}