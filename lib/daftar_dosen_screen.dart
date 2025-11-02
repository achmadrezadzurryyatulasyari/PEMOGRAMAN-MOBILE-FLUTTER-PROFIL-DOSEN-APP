import 'package:flutter/material.dart';
import 'main.dart';
import 'detail_dosen_screen.dart';
import 'splash_screen.dart'; // ⬅️ Import SplashScreen

class DaftarDosenScreen extends StatelessWidget {
  final List<Dosen> dosenList;

  const DaftarDosenScreen({super.key, required this.dosenList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PROFIL DOSEN UIN STS JAMBI', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.indigo, // Warna lebih kuat
        foregroundColor: Colors.white,
        elevation: 0, // Hilangkan bayangan AppBar
        // ⬅️ PENAMBAHAN FITUR KEMBALI KE HALAMAN AWAL
        actions: [
          IconButton(
            icon: const Icon(Icons.home), // Ikon Rumah/Home
            tooltip: 'Kembali ke Halaman Awal',
            onPressed: () {
              // Mengganti (Replace) rute saat ini dengan SplashScreen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SplashScreen(),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
        // ⬆️ AKHIR PENAMBAHAN
      ),
      // Background yang sedikit berbeda
      body: Container(
        color: Colors.indigo.shade50,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          itemCount: dosenList.length,
          itemBuilder: (context, index) {
            final dosen = dosenList[index];
            return DosenCardKeren(dosen: dosen); // Widget BARU
          },
        ),
      ),
    );
  }
}

// Widget Card Dosen Versi Keren
class DosenCardKeren extends StatelessWidget {
  final Dosen dosen;

  const DosenCardKeren({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return InkWell( // Menggunakan InkWell untuk efek klik (ripple effect)
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailDosenScreen(dosen: dosen),
          ),
        );
      },
      child: Container(
        height: 120, // Ketinggian Card tetap
        margin: const EdgeInsets.only(bottom: 20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [ // Menambahkan bayangan yang lebih halus dan keren
            BoxShadow(
              color: Colors.indigo.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Foto Profil dengan Hero Animation
            Hero(
              tag: dosen.nidn,
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage(dosen.fotoAssetPath),
                backgroundColor: Colors.indigo.shade100,
              ),
            ),
            const SizedBox(width: 15),

            // Detail Teks
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dosen.nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: Colors.indigo,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dosen.bidangKeahlian,
                    style: TextStyle(
                      color: Colors.amber.shade700,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'NIDN: ${dosen.nidn}',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // Ikon
            const Icon(
                Icons.chevron_right,
                color: Colors.indigo,
                size: 30
            ),
          ],
        ),
      ),
    );
  }
}