import 'package:flutter/material.dart';
import 'daftar_dosen_screen.dart'; // Import halaman 1
import 'splash_screen.dart';

// ===================================
// MODEL DATA DOSEN
// ===================================
class Dosen {
  final String nama;
  final String nidn;
  final String bidangKeahlian;
  final String email;
  final String fotoAssetPath;
  final String deskripsi;

  Dosen({
    required this.nama,
    required this.nidn,
    required this.bidangKeahlian,
    required this.email,
    required this.fotoAssetPath,
    required this.deskripsi,
  });
}

// ===================================
// DATA DUMMY (Contoh Data)
// ===================================
final List<Dosen> daftarDosen = [
  Dosen(
    nama: 'Achmad Reza Dzurryyatul Asyari, M.Kom',
    nidn: '701230011',
    bidangKeahlian: 'Pemograman Web',
    email: 'achmadreza@uin.ac.id',
    fotoAssetPath: 'assets/images/ACHMAD REZA DZURRYYATUL ASYARI.jpg',
    deskripsi: 'Pakar di bidang pengembangan aplikasi web dan sistem terdistribusi. Aktif sebagai konsultan IT.',
  ),
  Dosen(
    nama: 'Prof. Reza, Ph.D.',
    nidn: '701230012',
    bidangKeahlian: 'Jaringan Komputer & Keamanan',
    email: 'reza@uin.ac.id',
    fotoAssetPath: 'assets/images/Gambar WhatsApp 2025-09-28 pukul 17.41.39_3071cadc.jpg',
    deskripsi: 'Peneliti senior dengan fokus pada keamanan siber dan arsitektur jaringan skala besar.',
  ),
  Dosen(
    nama: 'Dr. Achmad Reza',
    nidn: '701230013',
    bidangKeahlian: 'Kecerdasan Buatan',
    email: 'achmad.reza@uin.ac.id',
    fotoAssetPath: 'assets/images/Gambar WhatsApp 2025-09-13 pukul 21.42.56_0f434038.jpg',
    deskripsi: 'Spesialis dalam Machine Learning, Deep Learning, dan pemrosesan bahasa alami (NLP).',
  ),
];

// ===================================
// TITIK MASUK APLIKASI
// ===================================
void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Tema warna agar tampilan menarik
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
          secondary: Colors.amber,
        ),
        useMaterial3: true,
      ),
      // Halaman awal
      home: const SplashScreen(),
    );
  }
}