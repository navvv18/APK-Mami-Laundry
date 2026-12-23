import 'package:flutter/material.dart';

import '../models/layanan.dart';
import '../screens/buatpesanan.dart';

class LayananCard extends StatelessWidget {
  final Layanan layanan;

  const LayananCard({super.key, required this.layanan});

  @override
  Widget build(BuildContext context) {
    IconData iconData;

    if (layanan.icon == "cuci") {
      iconData = Icons.water_drop_outlined;
    } else if (layanan.icon == "setrika") {
      iconData = Icons.horizontal_rule;
    } else if (layanan.icon == "setrika_saja") {
      iconData = Icons.crop_free;
    } else if (layanan.icon == "express") {
      iconData = Icons.bolt;
    } else {
      iconData = Icons.bed_outlined;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          // ICON LAYANAN
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xffE8F1FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(iconData, color: const Color(0xff4385F5), size: 25),
          ),

          const SizedBox(width: 12),

          // INFORMASI LAYANAN
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  layanan.nama,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff183B5D),
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  layanan.deskripsi,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),

                const SizedBox(height: 4),

                Text(
                  layanan.harga,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xff4385F5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // TOMBOL PILIH
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BuatPesanan(layanan: layanan),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff3478F6),
              foregroundColor: Colors.white,
              elevation: 3,
              shadowColor: const Color(0x553478F6),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Pilih",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
