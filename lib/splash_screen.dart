import 'package:flutter/material.dart';
import 'main.dart';
import 'daftar_dosen_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  // Ganti path ini dengan path logo universitas Anda
  final String _logoAssetPath = 'assets/images/Logo_UIN_STS_Jambi.jpg';

  // Ganti teks ini dengan nama dan deskripsi universitas Anda
  final String _namaUniversitas = 'UNIVERSITAS ISLAM NEGERI SULTHAN THAHA SAIFUDDIN JAMBI';
  final String _deskripsiUniversitas =
      'Pusat keunggulan riset dan pendidikan di bidang Informatika, melahirkan inovator digital terkemuka untuk masa depan bangsa.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Latar belakang Gradient yang Lebih Dinamis
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1A237E), // Deep Indigo (lebih elegan)
              Color(0xFF3F51B5), // Indigo
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          // Tambahkan SingleChildScrollView agar responsif pada perangkat kecil
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // 1. Area Logo Universitas
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.0), // Sudut membulat untuk estetika
                  child: Image.asset(
                    _logoAssetPath,
                    height: 120,
                    width: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 30),

                // 2. Nama Universitas (Bold dan Shadow)
                Text(
                  _namaUniversitas,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.5,
                    shadows: [ // Menambahkan sedikit bayangan teks
                      Shadow(
                        blurRadius: 5.0,
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                ),

                // 3. Deskripsi Universitas (Elegan)
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2), // Background transparan
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _deskripsiUniversitas,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontStyle: FontStyle.normal,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                // 4. Tombol Aksi Masuk
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigasi ke Daftar Dosen
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DaftarDosenScreen(dosenList: daftarDosen),
                      ),
                    );
                  },
                  icon: const Icon(Icons.school, size: 20), // Ikon yang lebih relevan
                  label: const Text(
                    'LIHAT PROFIL DOSEN',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.indigo.shade800,
                    backgroundColor: Colors.amberAccent, // Warna yang kontras dan menarik
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}