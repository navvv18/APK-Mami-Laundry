import 'package:flutter/material.dart';

import '../models/layanan.dart';
import 'detailpesanan.dart';

class BuatPesanan extends StatefulWidget {
  final Layanan layanan;

  const BuatPesanan({
    super.key,
    required this.layanan,
  });

  @override
  State<BuatPesanan> createState() => _BuatPesananState();
}

class _BuatPesananState extends State<BuatPesanan> {
  double berat = 4.0;
  String metode = "Antar & Jemput";

  final TextEditingController alamatController =
      TextEditingController(
    text: "Jl. Merdeka No. 12, Karawang",
  );

  final TextEditingController catatanController =
      TextEditingController(
    text: "Pisahkan baju putih dan berwarna",
  );

  String tanggal = "12 Agu";
  String waktu = "16.00";

  int hargaPerKg = 10000;

  @override
  void initState() {
    super.initState();

    String harga = widget.layanan.harga
        .replaceAll("Rp ", "")
        .replaceAll(".", "")
        .split("/")[0]
        .trim();

    hargaPerKg = int.tryParse(harga) ?? 10000;
  }

  String formatRupiah(int angka) {
    return "Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => "${match[1]}.",
    )}";
  }

  int get total {
    return (hargaPerKg * berat).round();
  }

  void tambahBerat() {
    setState(() {
      berat += 0.5;
    });
  }

  void kurangBerat() {
    if (berat > 0.5) {
      setState(() {
        berat -= 0.5;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
          "Buat Pesanan",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // CARD LAYANAN
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: Row(
                children: [

                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xffE8F1FF),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(
                      Icons.local_laundry_service_outlined,
                      color: Color(0xff4385F5),
                      size: 25,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          widget.layanan.nama,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff183B5D),
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          widget.layanan.harga,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // PERKIRAAN BERAT
            const Text(
              "PERKIRAAN BERAT",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 7),

            Container(
              height: 52,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xffE2EAF4),
                ),
              ),

              child: Row(
                children: [

                  Expanded(
                    child: Text(
                      "${berat.toStringAsFixed(1)} kg",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  IconButton(
                    onPressed: kurangBerat,
                    icon: const Icon(
                      Icons.remove,
                      size: 18,
                      color: Color(0xff4385F5),
                    ),
                  ),

                  IconButton(
                    onPressed: tambahBerat,
                    icon: const Icon(
                      Icons.add,
                      size: 18,
                      color: Color(0xff4385F5),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // METODE PENGAMBILAN
            const Text(
              "METODE PENGAMBILAN",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 7),

            Row(
              children: [

                // ANTAR & JEMPUT
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        metode = "Antar & Jemput";
                      });
                    },

                    child: Container(
                      height: 72,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(16),
                        border: Border.all(
                          color: metode ==
                                  "Antar & Jemput"
                              ? const Color(0xff4385F5)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Icon(
                            Icons.local_shipping_outlined,
                            color: metode ==
                                    "Antar & Jemput"
                                ? const Color(0xff4385F5)
                                : Colors.grey,
                            size: 21,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Antar & Jemput",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: metode ==
                                      "Antar & Jemput"
                                  ? const Color(0xff183B5D)
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // ANTAR SENDIRI
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        metode = "Antar Sendiri";
                      });
                    },

                    child: Container(
                      height: 72,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(16),
                        border: Border.all(
                          color: metode ==
                                  "Antar Sendiri"
                              ? const Color(0xff4385F5)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Icon(
                            Icons.location_on_outlined,
                            color: metode ==
                                    "Antar Sendiri"
                                ? const Color(0xff4385F5)
                                : Colors.grey,
                            size: 21,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Antar Sendiri",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: metode ==
                                      "Antar Sendiri"
                                  ? const Color(0xff183B5D)
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ALAMAT
            const Text(
              "Alamat Penjemputan",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 7),

            TextField(
              controller: alamatController,
              decoration: InputDecoration(
                prefixIcon: const Icon(
                  Icons.location_on_outlined,
                  color: Colors.grey,
                  size: 20,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // TANGGAL DAN WAKTU
            Row(
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Tanggal",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 7),

                      GestureDetector(
                        onTap: () async {
                          DateTime? pilihTanggal =
                              await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030),
                            initialDate: DateTime.now(),
                          );

                          if (pilihTanggal != null) {
                            setState(() {
                              tanggal =
                                  "${pilihTanggal.day} Agu";
                            });
                          }
                        },

                        child: Container(
                          height: 52,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(14),
                          ),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.access_time,
                                size: 18,
                                color: Colors.grey,
                              ),

                              const SizedBox(width: 8),

                              Text(
                                tanggal,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Waktu",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 7),

                      GestureDetector(
                        onTap: () async {
                          TimeOfDay? pilihWaktu =
                              await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );

                          if (pilihWaktu != null) {
                            setState(() {
                              waktu =
                                  pilihWaktu.format(context);
                            });
                          }
                        },

                        child: Container(
                          height: 52,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(14),
                          ),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.access_time,
                                size: 18,
                                color: Colors.grey,
                              ),

                              const SizedBox(width: 8),

                              Text(
                                waktu,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // CATATAN
            const Text(
              "Catatan Tambahan",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 7),

            TextField(
              controller: catatanController,
              decoration: InputDecoration(
                hintText: "Masukkan catatan",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // ESTIMASI TOTAL
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xffEAF2FF),
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                children: [

                  const Text(
                    "Estimasi Total",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    formatRupiah(total),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff183B5D),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // TOMBOL PESAN SEKARANG
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const DetailPesanan(),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xff3478F6),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(16),
                  ),
                ),

                child: const Text(
                  "Pesan Sekarang",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}