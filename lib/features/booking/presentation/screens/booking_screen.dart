import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/booking_widgets.dart';
import 'payment_screen.dart';

/// 2. Pemesanan Tiket (dipisah dari bihar.dart).
class BookingPage extends StatefulWidget {
  final String tourTitle;
  final int pricePerPerson;
  final String imagePath;

  const BookingPage({
    super.key,
    required this.tourTitle,
    required this.pricePerPerson,
    required this.imagePath,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _namaCtrl = TextEditingController(text: 'Muhammad Zacky');
  final _waCtrl = TextEditingController(text: '0812-3456-7890');
  final _nikCtrl = TextEditingController(text: '3302192803020001');
  late final List<DateTime> _pilihanTanggal;
  late DateTime _tanggalDipilih;
  int _jumlahPeserta = 2;
  bool _pakaiSafe = true;

  @override
  void initState() {
    super.initState();
    final mulai = DateTime.now().add(const Duration(days: 1));
    _pilihanTanggal = List.generate(5, (i) => mulai.add(Duration(days: i)));
    _tanggalDipilih = _pilihanTanggal[1];
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _waCtrl.dispose();
    _nikCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primary = AppColors.bookingPrimary;
    const biayaSafePerOrang = 15000;
    final subtotal = _jumlahPeserta * widget.pricePerPerson +
        (_pakaiSafe ? _jumlahPeserta * biayaSafePerOrang : 0);

    return Scaffold(
      backgroundColor: AppColors.bookingBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Pemesanan Tiket',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.bookingMintSurface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Tahap 1/2',
              style: TextStyle(
                color: primary,
                fontWeight: FontWeight.bold,
                fontSize: 11.5,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.bookingCardBorder),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: BookingPhoto(
                      path: widget.imagePath,
                      width: 60,
                      height: 60,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.tourTitle,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Mitra Resmi TNBTS • ${formatRupiah(widget.pricePerPerson)} / tiket',
                          style: const TextStyle(color: primary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'PILIH TANGGAL KUNJUNGAN',
              style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 68,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _pilihanTanggal.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final d = _pilihanTanggal[i];
                  final aktif = d.year == _tanggalDipilih.year &&
                      d.month == _tanggalDipilih.month &&
                      d.day == _tanggalDipilih.day;
                  const hari = [
                    'Sen',
                    'Sel',
                    'Rab',
                    'Kam',
                    'Jum',
                    'Sab',
                    'Min'
                  ];
                  return InkWell(
                    onTap: () => setState(() => _tanggalDipilih = d),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 66,
                      decoration: BoxDecoration(
                        color: aktif ? primary : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color:
                                aktif ? primary : AppColors.bookingCardBorder),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            hari[d.weekday - 1],
                            style: TextStyle(
                              fontSize: 11.5,
                              color: aktif ? Colors.white70 : Colors.grey,
                            ),
                          ),
                          Text(
                            formatTanggalPendek(d),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: aktif ? Colors.white : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.bookingCardBorder),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Jumlah Tiket Wisatawan',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Termasuk Simaksi TNBTS & Jeep',
                            style:
                                TextStyle(fontSize: 11.5, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton.outlined(
                        onPressed: _jumlahPeserta > 1
                            ? () => setState(() => _jumlahPeserta--)
                            : null,
                        icon: const Icon(Icons.remove, size: 18),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          '$_jumlahPeserta',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton.outlined(
                        onPressed: _jumlahPeserta < 6
                            ? () => setState(() => _jumlahPeserta++)
                            : null,
                        icon: const Icon(Icons.add, size: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'DATA KONTAK PEMESAN (E-TIKET & DRIVER)',
              style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _namaCtrl,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.person_outline),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _waCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.phone_outlined),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _nikCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.badge_outlined),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: () => setState(() => _pakaiSafe = !_pakaiSafe),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _pakaiSafe
                      ? AppColors.bookingMintSurface
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _pakaiSafe
                        ? AppColors.bookingMintBorder
                        : AppColors.bookingCardBorder,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _pakaiSafe
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                      color: primary,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JelajahSafe™ Proteksi Evakuasi & Medis',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13.5),
                          ),
                          Text(
                            'Kompensasi cuaca buruk & evakuasi darurat (+Rp 15.000/tiket)',
                            style: TextStyle(
                                fontSize: 11.5, color: Colors.black54),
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
      ),
      bottomNavigationBar: BookingBottomBar(
        label: 'Total $_jumlahPeserta Pengunjung',
        amountText: formatRupiah(subtotal),
        buttonText: 'Lanjut Pembayaran →',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PaymentPage(
                tourTitle: widget.tourTitle,
                pricePerPerson: widget.pricePerPerson,
                guestCount: _jumlahPeserta,
                departureDate: _tanggalDipilih,
                customerName: _namaCtrl.text.trim().isEmpty
                    ? 'Muhammad Zacky'
                    : _namaCtrl.text.trim(),
                whatsapp: _waCtrl.text.trim().isEmpty
                    ? '0812-3456-7890'
                    : _waCtrl.text.trim(),
                nik: _nikCtrl.text.trim().isEmpty
                    ? '3302192803020001'
                    : _nikCtrl.text.trim(),
                includeSafe: _pakaiSafe,
              ),
            ),
          );
        },
      ),
    );
  }
}
