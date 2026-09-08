import 'package:flutter/material.dart';

// Palet Warna UI
const Color _primaryColor = Color(0xFF075985);
const Color _textDark = Color(0xFF1E293B);
const Color _textBody = Color(0xFF475569);
const Color _background = Color(0xFFEAF3FA);
const Color _pastelColor = Color(0xFFE0F2FE); // Warna pastel untuk Screen 2

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas #4 Mobile Developer',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor),
      ),
      home: const PricingCatalogScreen(),
    );
  }
}

// MODEL DATA PAKET KATALOG
class PricingPackage {
  final String packageName;
  final String description;
  final String price;
  final String duration;
  final List<String> features;
  final IconData icon;
  final String badgeLabel;
  final bool isPopular;

  const PricingPackage({
    required this.packageName,
    required this.description,
    required this.price,
    required this.duration,
    required this.features,
    required this.icon,
    this.badgeLabel = 'Rekomendasi',
    this.isPopular = false,
  });
}

// ==========================================
// SCREEN 1: BERANDA / KATALOG (StatelessWidget)
// ==========================================
class PricingCatalogScreen extends StatelessWidget {
  const PricingCatalogScreen({super.key});

  // Wajib 3 cards data sesuai instruksi
  final List<PricingPackage> packages = const [
    PricingPackage(
      packageName: 'Paket Pemula',
      description: 'Solusi dasar untuk portofolio dan profil usaha kecil.',
      price: 'Rp 1.500.000',
      duration: '/ proyek',
      icon: Icons.rocket_launch,
      badgeLabel: 'Hemat',
      isPopular: false,
      features: [
        'Desain Landing Page',
        'Hosting & Domain 1 Tahun',
        'Integrasi WhatsApp Form',
      ],
    ),
    PricingPackage(
      packageName: 'Paket Profesional',
      description: 'Solusi layanan IT lengkap untuk skala operasional bisnis.',
      price: 'Rp 5.000.000',
      duration: '/ proyek',
      icon: Icons.laptop_mac,
      badgeLabel: 'Terpopuler',
      isPopular: true,
      features: [
        'Desain UI/UX Khusus',
        'Setup Database Relasional',
        'Konsultasi IT & Maintenance',
        'Audit Keamanan Standar',
      ],
    ),
    PricingPackage(
      packageName: 'Paket Enterprise',
      description:
          'Infrastruktur berskala besar dengan arsitektur cloud teruji.',
      price: 'Rp 12.000.000',
      duration: '/ proyek',
      icon: Icons.business,
      badgeLabel: 'Prioritas',
      isPopular: false,
      features: [
        'Aplikasi Multi-Platform',
        'Dedicated Server Setup',
        'SLA Support 24/7 Garansi',
        'Dedicated Project Manager',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Katalog Layanan IT',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
      ),
      // ListView berisi 3 card yang dapat diklik
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        itemCount: packages.length,
        itemBuilder: (context, index) {
          final item = packages[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: PricingCardWidget(
              item: item,
              onSelect: () {
                // Stack Navigation (Navigator.push) menuju Screen 2
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailCatalogScreen(item: item),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// WIDGET CARD KATALOG (SCREEN 1)
class PricingCardWidget extends StatelessWidget {
  final PricingPackage item;
  final VoidCallback onSelect;

  const PricingCardWidget({
    super.key,
    required this.item,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: item.isPopular ? _primaryColor : Colors.grey.shade200,
          width: item.isPopular ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              Row(
                children: [
                  Icon(item.icon, size: 40, color: _primaryColor),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.packageName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        Text(
                          '${item.price} ${item.duration}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: _primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.description,
                style: const TextStyle(fontSize: 13, color: _textBody),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSelect,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Lihat Detail Paket',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          if (item.isPopular)
            Positioned(
              top: -28,
              right: -5,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      item.badgeLabel,
                      style: const TextStyle(
                        fontSize: 11,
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

// ==========================================
// SCREEN 2: DETAIL KATALOG (StatefulWidget)
// ==========================================
class DetailCatalogScreen extends StatefulWidget {
  final PricingPackage item;

  const DetailCatalogScreen({super.key, required this.item});

  @override
  State<DetailCatalogScreen> createState() => _DetailCatalogScreenState();
}

class _DetailCatalogScreenState extends State<DetailCatalogScreen> {
  // State interaktif: Toggle simpan/favorit layanan
  bool _isSaved = false;

  void _toggleSave() {
    setState(() {
      _isSaved = !_isSaved;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isSaved
              ? '${widget.item.packageName} disimpan ke daftar favorit!'
              : '${widget.item.packageName} dihapus dari favorit.',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // AppBar otomatis menyediakan tombol kembali (Back Icon) pada stack
      appBar: AppBar(
        title: const Text('Detail Layanan IT'),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Kembali ke Screen 1
            Navigator.pop(context);
          },
        ),
      ),
      // Requirement: Tata letak vertikal menggunakan Column
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ikon Utama Layanan
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _pastelColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.item.icon, size: 64, color: _primaryColor),
              ),
            ),
            const SizedBox(height: 20),

            // Nama Paket
            Text(
              widget.item.packageName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 6),

            // Harga dan Durasi
            Text(
              '${widget.item.price} ${widget.item.duration}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: _primaryColor,
              ),
            ),
            const SizedBox(height: 16),

            // Requirement: Container berlatar warna pastel + padding untuk deskripsi/bio
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: _pastelColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.lightBlue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Deskripsi Layanan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.item.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: _textBody,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Cakupan Fitur Termasuk:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 8),

            // Daftar fitur item
            Expanded(
              child: ListView(
                children: widget.item.features.map((feat) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 18,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            feat,
                            style: const TextStyle(
                              fontSize: 14,
                              color: _textBody,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            // Tombol Interaktif Perubahan State (StatefulWidget)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _toggleSave,
                icon: Icon(
                  _isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: _isSaved ? Colors.white : _primaryColor,
                ),
                label: Text(
                  _isSaved ? 'Tersimpan di Daftar Minat' : 'Simpan Layanan Ini',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _isSaved ? Colors.white : _primaryColor,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isSaved ? _primaryColor : _pastelColor,
                  elevation: _isSaved ? 2 : 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
