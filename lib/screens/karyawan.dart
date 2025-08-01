import 'package:flutter/material.dart';

class KaryawanDetail extends StatelessWidget {
  final Color darkGreen = const Color(0xFF1B3B2F);
  final Color background = const Color(0xFFD6D6D6);
  final Color softBrown = const Color(0xFFB68D40);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: darkGreen,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Daftar Karyawan', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              'Informasi Karyawan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 20),

            KaryawanCard(
              name: 'Ari Setiawan',
              role: 'Manajer',
              imageUrl: 'https://i.imgur.com/8ARGmHp.png',
              description:
              'Seorang manajer yang berpengalaman dalam mengelola pelayanan di barbershop.',
              greenAesthetic: darkGreen,
            ),
            const SizedBox(height: 16),

            KaryawanCard(
              name: 'Ryan',
              role: 'Barber',
              imageUrl: 'https://i.imgur.com/L0pRWgM.png',
              description:
              'Barber berpengalaman dengan keahlian dalam berbagai gaya rambut pria.',
              greenAesthetic: darkGreen,
            ),
            const SizedBox(height: 16),

            KaryawanCard(
              name: 'Riva',
              role: 'Barber',
              imageUrl: 'https://i.imgur.com/jAkGtHL.png',
              description:
              'Barber dengan keahlian dalam potongan rambut pendek dan fade.',
              greenAesthetic: darkGreen,
            ),
            const SizedBox(height: 16),

            KaryawanCard(
              name: 'Ren',
              role: 'Stylist',
              imageUrl: 'https://i.imgur.com/TK8t73L.png',
              description:
              'Stylist dengan keahlian dalam berbagai gaya rambut dan styling.',
              greenAesthetic: darkGreen,
            ),
            const SizedBox(height: 16),

            KaryawanCard(
              name: 'Rara',
              role: 'Kasir',
              imageUrl: 'https://i.imgur.com/Qm29rRa.png',
              description:
              'Kasir dengan kemampuan pelayanan pelanggan yang ramah dan cekatan.',
              greenAesthetic: darkGreen,
            ),
            const SizedBox(height: 16),

            KaryawanCard(
              name: 'Rico',
              role: 'Cleaning Service',
              imageUrl: 'https://i.imgur.com/MtctA8F.png',
              description:
              'Cleaning service yang bertanggung jawab menjaga kebersihan dan kenyamanan barbershop.',
              greenAesthetic: darkGreen,
            ),
          ],
        ),
      ),
    );
  }
}

class KaryawanCard extends StatelessWidget {
  final String name;
  final String role;
  final String imageUrl;
  final String description;
  final Color greenAesthetic;

  const KaryawanCard({
    super.key,
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.description,
    required this.greenAesthetic,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            left: 72,
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: greenAesthetic.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(72 + 12, 16, 12, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: greenAesthetic,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      role,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.brown[400],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        description,
                        style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 20,
            left: 0,
            bottom: 20,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[200],
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
