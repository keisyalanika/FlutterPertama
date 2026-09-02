import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF075985);
const Color _textDark = Color(0xFF1E293B);
const Color _textBody = Color(0xFF475569);
const Color _background = Color(0xFFEAF3FA);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tiered Pricing Card',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: const PricingPage(),
    );
  }
}

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Layanan IT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: PricingCard(
            packageName: 'Paket Profesional',
            description: 'Solusi layanan IT lengkap '
                'untuk kebutuhan bisnis Anda.',
            price: 'Rp 5.000.000',
            duration: '/ proyek',
            features: [
              'Desain UI/UX Khusus',
              'Setup Database',
              'Konsultasi IT',
              'Maintenance Sistem',
            ],
          ),
        ),
      ),
    );
  }
}

// KARTU PAKET LAYANAN (LAYER DASAR + STACK + BADGE)
class PricingCard extends StatelessWidget {
  final String packageName;
  final String description;
  final String price;
  final String duration;
  final List<String> features;
  final IconData icon;
  final String buttonLabel;
  final String badgeLabel;
  final bool showBadge;

  const PricingCard({
    super.key,
    required this.packageName,
    required this.description,
    required this.price,
    required this.duration,
    required this.features,
    this.icon = Icons.laptop_mac,
    this.buttonLabel = 'Pilih Paket',
    this.badgeLabel = 'Rekomendasi',
    this.showBadge = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(20),

      // Background putih
      decoration: BoxDecoration(
        color: Colors.white,

        // Sudut melengkung
        borderRadius: BorderRadius.circular(20),

        // Efek bayangan
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 7),
          ),
        ],
      ),

      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Isi utama kartu
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Memberikan ruang agar badge tidak menutupi icon
              const SizedBox(height: 15),

              // ICON LAYANAN
              Icon(icon, size: 70, color: _primaryColor),

              const SizedBox(height: 15),

              // NAMA PAKET
              Text(
                packageName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),

              const SizedBox(height: 8),

              // DESKRIPSI
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // GARIS PEMBATAS
              const Divider(),

              const SizedBox(height: 15),

              // HARGA & DURASI
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _primaryColor,
                      ),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      duration,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // JUDUL FITUR
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Fitur Layanan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // DAFTAR FITUR
              Column(
                children: features.map((f) => FeatureItem(text: f)).toList(),
              ),

              const SizedBox(height: 20),

              // TOMBOL
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Aksi ketika tombol ditekan
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$packageName dipilih!')),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: Text(
                    buttonLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // BADGE MELAYANG
          if (showBadge)
            Positioned(
              top: -20,
              right: -5,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.white),

                    const SizedBox(width: 4),

                    Text(
                      badgeLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// WIDGET UNTUK SETIAP FITUR
class FeatureItem extends StatelessWidget {
  final String text;

  const FeatureItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        children: [
          const Icon(Icons.check, size: 20, color: Colors.green),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: _textBody),
            ),
          ),
        ],
      ),
    );
  }
}
