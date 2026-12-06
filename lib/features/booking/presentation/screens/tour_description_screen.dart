import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/booking_widgets.dart';
import 'booking_screen.dart';

/// 1. Detail Paket / Deskripsi Wisata (dipisah dari bihar.dart).
class TourDescriptionPage extends StatefulWidget {
  final String title;
  final int pricePerPerson;
  final String imagePath;
  final String locationText;

  const TourDescriptionPage({
    super.key,
    required this.title,
    required this.pricePerPerson,
    required this.imagePath,
    this.locationText = 'Taman Nasional Bromo Tengger Semeru, Jatim',
  });

  @override
  State<TourDescriptionPage> createState() => _TourDescriptionPageState();
}

class _TourDescriptionPageState extends State<TourDescriptionPage> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    const primary = AppColors.bookingPrimary;
    const fasilitas = [
      'Tiket Masuk Resmi Balai Besar TNBTS (Simaksi)',
      'Sewa Jeep Hardtop 4x4 PP + Driver Ramah',
      'Pemandu Lokal Berlisensi Resmi',
      'Kunjungan: Penanjakan 1, Kawah Bromo, Pasir Berbisik',
    ];

    return Scaffold(
      backgroundColor: AppColors.bookingBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 255,
            pinned: true,
            backgroundColor: primary,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: Colors.black87, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: Icon(
                      _saved ? Icons.bookmark : Icons.bookmark_border,
                      color: _saved ? primary : Colors.black87,
                      size: 20,
                    ),
                    onPressed: () => setState(() => _saved = !_saved),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  BookingPhoto(path: widget.imagePath),
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '🛡 Mitra Resmi Balai Besar TNBTS • Pemandu Berlisensi',
                        style: TextStyle(color: Colors.white, fontSize: 11.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '📍 ${widget.locationText}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12.5),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF6E5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '★ 4.9 (420 ulasan)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB4650E),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.bookingMintSurface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Paling Diminati',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    children: [
                      Expanded(
                          child: BookingInfoChip(
                              title: 'Jam 12', subtitle: 'Dini Hari')),
                      SizedBox(width: 8),
                      Expanded(
                          child: BookingInfoChip(
                              title: 'Jeep 4x4', subtitle: 'Maks 6 Org')),
                      SizedBox(width: 8),
                      Expanded(
                          child: BookingInfoChip(
                              title: 'Santai', subtitle: 'Semua Umur')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.bookingMintSurface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.bookingMintBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Fasilitas Sudah Termasuk (All-in):',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        ...fasilitas.map(
                          (f) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                const Icon(Icons.check,
                                    size: 16, color: primary),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: Text(f,
                                        style:
                                            const TextStyle(fontSize: 13))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BookingBottomBar(
        label: 'Total per orang',
        amountText: formatRupiah(widget.pricePerPerson),
        buttonText: 'Pilih Tanggal & Pesan →',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BookingPage(
                tourTitle: widget.title,
                pricePerPerson: widget.pricePerPerson,
                imagePath: widget.imagePath,
              ),
            ),
          );
        },
      ),
    );
  }
}
