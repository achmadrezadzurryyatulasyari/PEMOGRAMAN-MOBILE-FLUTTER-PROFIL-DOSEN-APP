import 'package:flutter/material.dart';
import 'main.dart';

class DetailDosenScreen extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenScreen({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    // Menggunakan CustomScrollView dan SliverAppBar untuk efek "scrolling keren"
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // SliverAppBar (Header yang bisa melar)
          SliverAppBar(
            expandedHeight: 250.0,
            floating: false,
            pinned: true, // AppBar tetap di atas saat di-scroll
            backgroundColor: Colors.indigo,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                dosen.nama,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                ),
              ),
              background: _buildHeaderBackground(context), // Header dengan Gradient
            ),
          ),

          // Konten Detail
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // 1. Deskripsi Dosen
                      _buildSectionTitle('Tentang Dosen'),
                      _buildDescriptionCard(dosen.deskripsi),

                      const SizedBox(height: 25),

                      // 2. Informasi Akademik
                      _buildSectionTitle('Informasi Akademik & Kontak'),
                      _buildDetailCard(Icons.badge, 'NIDN', dosen.nidn, Colors.indigo),
                      _buildDetailCard(Icons.science, 'Bidang Keahlian', dosen.bidangKeahlian, Colors.amber.shade700),
                      _buildDetailCard(Icons.email, 'Email Kampus', dosen.email, Colors.green),

                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget Header Background dengan Gradient dan Foto
  Widget _buildHeaderBackground(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // Gradient Warna
        gradient: LinearGradient(
          colors: [Colors.indigo.shade800, Colors.indigo.shade400],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            Hero( // Animasi Hero
              tag: dosen.nidn,
              child: CircleAvatar(
                radius: 65,
                backgroundImage: AssetImage(dosen.fotoAssetPath),
                backgroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Widget untuk Judul Bagian
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 0.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: Colors.indigo.shade700,
        ),
      ),
    );
  }

  // Widget untuk Kartu Deskripsi
  Widget _buildDescriptionCard(String description) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          description,
          style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
        ),
      ),
    );
  }

  // Widget untuk Kartu Detail Informasi
  Widget _buildDetailCard(IconData icon, String label, String value, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: color.withOpacity(0.5), width: 1), // Border warna
      ),
      margin: const EdgeInsets.only(bottom: 15.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: <Widget>[
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}