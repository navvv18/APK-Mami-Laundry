import 'package:flutter/material.dart';

class EditProfilPage extends StatefulWidget {
  const EditProfilPage({super.key});

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  final TextEditingController namaController =
      TextEditingController(text: 'Azka Ahmad Irfani');

  final TextEditingController emailController =
      TextEditingController(text: 'Azkawhoshsh@email.com');

  final TextEditingController noHpController =
      TextEditingController(text: '0838-3323-5589');

  final TextEditingController alamatController =
      TextEditingController(text: 'Jl.Merdeka No.12,Karawang');

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    noHpController.dispose();
    alamatController.dispose();
    super.dispose();
  }

  void simpanData() {
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil berhasil disimpan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C2E4F),
        foregroundColor: Colors.white,
        title: const Text(
          'Edit Profil',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFFFFFCFD),
              child: Icon(
                Icons.person,
                size: 45,
                color: Color(0xFF777777),
              ),
            ),

            const SizedBox(height: 25),

            _inputField(
              controller: namaController,
              label: 'Nama',
              icon: Icons.person_outline,
            ),

            const SizedBox(height: 15),

            _inputField(
              controller: emailController,
              label: 'Email',
              icon: Icons.email_outlined,
            ),

            const SizedBox(height: 15),

            _inputField(
              controller: noHpController,
              label: 'Nomor HP',
              icon: Icons.phone_outlined,
            ),

            const SizedBox(height: 15),

            _inputField(
              controller: alamatController,
              label: 'Alamat',
              icon: Icons.location_on_outlined,
              maxLines: 3,
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: simpanData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C2E4F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Simpan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF5B8DEF),
        ),
        filled: true,
        fillColor: const Color(0xFFFFFCFD),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}