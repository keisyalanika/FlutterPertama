import 'dart:async';

import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF2E5AAC);
const Color _pastelColor = Color(0xFFE3F2FD);
const Color _textDark = Color(0xFF1F2937);
const Color _textBody = Color(0xFF4B5563);

class PricingPackage {
  final String packageName;
  final String price;
  final String duration;
  final String description;
  final IconData icon;
  final List<String> features;

  const PricingPackage({
    required this.packageName,
    required this.price,
    required this.duration,
    required this.description,
    required this.icon,
    required this.features,
  });

  String get priceLabel => '$price $duration';
}

const List<PricingPackage> _pricingPackages = [
  PricingPackage(
    packageName: 'Paket Pemula',
    price: 'Rp 1.500.000',
    duration: '/ proyek',
    description:
        'Cocok untuk usaha kecil yang baru mulai go-digital. Termasuk pembuatan '
        'website sederhana, halaman profil, dan dukungan dasar selama sebulan.',
    icon: Icons.web,
    features: [
      'Pembuatan Website Sederhana',
      'Halaman About & Contact',
      'Responsif di Perangkat Mobile',
      '1 Bulan Garansi Perbaikan',
    ],
  ),
  PricingPackage(
    packageName: 'Paket Profesional',
    price: 'Rp 5.000.000',
    duration: '/ proyek',
    description:
        'Solusi lengkap untuk bisnis berkembang yang butuh tampilan premium, '
        'sistem database, serta perawatan dan keamanan yang terjaga.',
    icon: Icons.laptop_mac,
    features: [
      'Desain UI/UX Khusus',
      'Setup Database Relasional',
      'Konsultasi IT & Maintenance',
      'Audit Keamanan Standar',
    ],
  ),
  PricingPackage(
    packageName: 'Paket Enterprise',
    price: 'Rp 12.000.000',
    duration: '/ proyek',
    description:
        'Skala perusahaan besar dengan kebutuhan tinggi: arsitektur cloud, '
        'integrasi sistem lama, dan tim IT dedicated yang siap 24/7.',
    icon: Icons.cloud,
    features: [
      'Arsitektur Cloud Multiserver',
      'Integrasi API & Sistem Legacy',
      'Tim IT Dedicated 24/7',
      'Audit Keamanan Lanjutan',
    ],
  ),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Layanan IT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor),
        useMaterial3: true,
        primaryColor: _primaryColor,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const CatalogScreen(),
    );
  }
}

// ==========================================
// SCREEN 1: KATALOG LAYANAN IT
// ==========================================
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Katalog Layanan IT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _pricingPackages.length,
        itemBuilder: (context, index) {
          final item = _pricingPackages[index];
          final isPopular = index == 1;
          return _PricingCard(item: item, isPopular: isPopular);
        },
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final PricingPackage item;
  final bool isPopular;

  const _PricingCard({required this.item, this.isPopular = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isPopular
            ? const BorderSide(color: _primaryColor, width: 1.5)
            : BorderSide.none,
      ),
      color: isPopular ? const Color(0xFFF5F9FF) : Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _pastelColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item.icon, size: 32, color: _primaryColor),
                ),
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
                      const SizedBox(height: 4),
                      Text(
                        item.priceLabel,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isPopular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Terpopuler',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              item.description,
              style: const TextStyle(fontSize: 13, color: _textBody, height: 1.4),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DetailCatalogScreen(item: item),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward_ios, size: 16),
                label: const Text(
                  'Lihat Detail Paket',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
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
  // 1. STATE AKSI PENGGUNA (User Interaction)
  bool _isSaved = false;
  int _likeCount = 24;
  bool _isLiked = false;
  int _orderQty = 1;

  // 2. STATE AKSI SISTEM (Background Timer)
  late Timer _countdownTimer;
  int _promoSeconds = 3600; // Hitung mundur promo 1 jam

  @override
  void initState() {
    super.initState();
    // Aksi Sistem: Timer otomatis berdetik di latar belakang setiap 1 detik
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_promoSeconds > 0) {
        setState(() {
          _promoSeconds--;
        });
      } else {
        _countdownTimer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _countdownTimer.cancel(); // Bersihkan timer saat screen ditutup
    super.dispose();
  }

  // Format detik ke format mm:ss
  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Aksi Pengguna: Toggle Simpan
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

  // Aksi Pengguna: Tombol Suka / Like
  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detail Layanan IT'),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ikon Utama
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
            const SizedBox(height: 16),

            // Aksi Sistem: Banner Timer Otomatis
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.shade300),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.timer_outlined,
                    size: 20,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Promo Berakhir Dalam: ${_formatTime(_promoSeconds)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.orange.shade900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Nama Paket & Tombol Like (Aksi Pengguna)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.item.packageName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _textDark,
                    ),
                  ),
                ),
                InkWell(
                  onTap: _toggleLike,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _isLiked
                          ? Colors.red.shade50
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: _isLiked ? Colors.red : Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$_likeCount',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _isLiked ? Colors.red : _textBody,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Harga
            Text(
              widget.item.priceLabel,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _primaryColor,
              ),
            ),
            const SizedBox(height: 16),

            // Deskripsi (Warna Pastel Sesuai Requirement)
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
                      fontSize: 14,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.item.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: _textBody,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Aksi Pengguna: Counter Tambah Jumlah Pesanan / Lisensi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Jumlah Pesanan / Proyek:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: _textDark,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: () {
                          if (_orderQty > 1) {
                            setState(() => _orderQty--);
                          }
                        },
                      ),
                      Text(
                        '$_orderQty',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: () {
                          setState(() => _orderQty++);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Daftar Fitur
            const Text(
              'Cakupan Fitur Termasuk:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 8),
            ...widget.item.features.map((feat) {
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
                        style: const TextStyle(fontSize: 13, color: _textBody),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),

            // Aksi Pengguna: Tombol Simpan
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