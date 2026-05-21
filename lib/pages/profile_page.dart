import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF00897B),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header background
            Container(
              width: double.infinity,
              height: 120,
              color: const Color(0xFF00897B),
            ),

            // Card profil
            Transform.translate(
              offset: const Offset(0, -60),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Foto profil
                        CircleAvatar(
                          radius: 55,
                          backgroundImage: AssetImage(
                            "assets/images/profile.jpeg",
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Nama
                        const Text(
                          'Naedhiah Mokessa Della',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF212121),
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Jurusan
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00897B).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Sistem Informasi',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF00897B),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Divider
                        const Divider(height: 1),
                        const SizedBox(height: 16),

                        // Status / Deskripsi
                        const Text(
                          '',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),

                        // Info tambahan dengan Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _infoItem(Icons.school, 'Semester', '4'),
                            _dividerVertical(),
                            _infoItem(Icons.badge, 'NIM', '2400016020'),
                            _dividerVertical(),
                            _infoItem(Icons.star, 'IPK', '3.53'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Kartu informasi tambahan
            Transform.translate(
              offset: const Offset(0, -40),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tentang Saya',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF212121),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Mahasiswa aktif Sistem Informasi yang sedang belajar pengembangan aplikasi mobile menggunakan Flutter. '
                          'Mencoba membuat aplikasi kalkulator sederhana.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _contactRow(Icons.email, '2400016020@webmail.uad.ac.id'),
                        const SizedBox(height: 8),
                        _contactRow(Icons.phone, '+62 831-7073-1973'),
                        const SizedBox(height: 8),
                        _contactRow(Icons.location_on, 'Yogyakarta, Indonesia'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF00897B), size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _dividerVertical() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey.shade300,
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF00897B)),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }
}