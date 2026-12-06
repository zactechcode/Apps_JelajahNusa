import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/booking_widgets.dart';

/// 4. Pembayaran Berhasil (dipisah dari bihar.dart).
class PaymentSuccessPage extends StatelessWidget {
  final String kodeTransaksi;
  final String tourTitle;
  final int guestCount;
  final DateTime departureDate;
  final String paymentMethod;
  final int totalPaid;
  final String customerName;

  const PaymentSuccessPage({
    super.key,
    required this.kodeTransaksi,
    required this.tourTitle,
    required this.guestCount,
    required this.departureDate,
    required this.paymentMethod,
    required this.totalPaid,
    required this.customerName,
  });

  @override
  Widget build(BuildContext context) {
    const primary = AppColors.bookingPrimary;
    final labelLunas =
        paymentMethod.startsWith('QRIS') ? '✓ LUNAS (QRIS)' : '✓ LUNAS';

    return Scaffold(
      backgroundColor: AppColors.bookingBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            ),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          children: [
            const Text(
              'Pembayaran Berhasil! 🎉',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'E-Tiket resmi Taman Nasional TNBTS telah terbit dan siap digunakan saat tiba di gerbang.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.bookingMintSurface,
              child: Icon(Icons.check, color: primary, size: 36),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.bookingCardBorder),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          formatRupiah(totalPaid),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: primary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.bookingMintSurface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          labelLunas,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  BookingSummaryRow(
                    leftText: 'No. Transaksi',
                    rightText: kodeTransaksi,
                  ),
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Pemesan',
                    rightText: customerName,
                  ),
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Paket Wisata',
                    rightText: tourTitle,
                  ),
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Jadwal Trip',
                    rightText:
                        '${formatTanggalLengkap(departureDate)} (03:00 WIB)',
                  ),
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Kuota Peserta',
                    rightText: '$guestCount Orang Dewasa (WNI)',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.bookingMintSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.bookingMintBorder),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🧭 Driver Jeep & Guide Siap Menjemput',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Kontak Mas Rian (Driver Jeep) & QR Pass Masuk tersedia di menu E-Tiket.',
                    style: TextStyle(fontSize: 11.5, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/tickets',
                  (route) => false,
                ),
                child: const Text('Buka & Lihat E-Tiket Saya →'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              ),
              child: const Text(
                'Kembali ke Beranda',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
