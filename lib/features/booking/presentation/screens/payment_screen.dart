import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/booking_widgets.dart';
import 'payment_success_screen.dart';

/// 3. Pembayaran (dipisah dari bihar.dart).
class PaymentPage extends StatefulWidget {
  final String tourTitle;
  final int pricePerPerson;
  final int guestCount;
  final DateTime departureDate;
  final String customerName;
  final String whatsapp;
  final String nik;
  final bool includeSafe;

  const PaymentPage({
    super.key,
    required this.tourTitle,
    required this.pricePerPerson,
    required this.guestCount,
    required this.departureDate,
    required this.customerName,
    required this.whatsapp,
    required this.nik,
    required this.includeSafe,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _metode = 'QRIS (Semua Bank & E-Wallet)';
  int _detik = 14 * 60 + 59;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _detik > 0) setState(() => _detik--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primary = AppColors.bookingPrimary;
    final paketTotal = widget.pricePerPerson * widget.guestCount;
    final safeTotal = widget.includeSafe ? 15000 * widget.guestCount : 0;
    const adminTnbts = 2000;
    const diskonVoucher = 32000;
    final totalTagihan =
        (paketTotal + safeTotal + adminTnbts - diskonVoucher).clamp(0, 1 << 30);

    final m = (_detik ~/ 60).toString().padLeft(2, '0');
    final s = (_detik % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: AppColors.bookingBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Pembayaran',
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
              'Tahap 2/2',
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
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF6E5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF5D49B)),
              ),
              child: Text(
                '🕒 Selesaikan pembayaran dalam $m:$s',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFB4650E),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.bookingCardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Rincian Tagihan',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  BookingSummaryRow(
                    leftText: '${widget.guestCount}x Bromo Sunrise + Jeep Paket',
                    rightText: formatRupiah(paketTotal),
                  ),
                  if (widget.includeSafe) ...[
                    const SizedBox(height: 6),
                    BookingSummaryRow(
                      leftText:
                          '${widget.guestCount}x JelajahSafe Proteksi Medis',
                      rightText: formatRupiah(safeTotal),
                    ),
                  ],
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Biaya Layanan Gerbang TNBTS',
                    rightText: formatRupiah(adminTnbts),
                  ),
                  const SizedBox(height: 6),
                  BookingSummaryRow(
                    leftText: 'Promo Voucher Petualang',
                    rightText: '-${formatRupiah(diskonVoucher)}',
                    rightColor: primary,
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text('Total Tagihan',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Text(
                        formatRupiah(totalTagihan),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'PILIH METODE PEMBAYARAN',
              style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey),
            ),
            const SizedBox(height: 8),
            PaymentMethodCard(
              title: 'QRIS (Semua Bank & E-Wallet)',
              subtitle:
                  'BCA, Livin, GoPay, OVO, ShopeePay & Dana tanpa biaya admin.',
              icon: Icons.qr_code_2,
              selected: _metode == 'QRIS (Semua Bank & E-Wallet)',
              onTap: () =>
                  setState(() => _metode = 'QRIS (Semua Bank & E-Wallet)'),
            ),
            const SizedBox(height: 8),
            PaymentMethodCard(
              title: 'Virtual Account (BCA, Mandiri, BRI, BNI)',
              subtitle: 'Nomor VA terbit otomatis & verifikasi instan.',
              icon: Icons.account_balance,
              selected: _metode == 'Virtual Account (BCA, Mandiri, BRI, BNI)',
              onTap: () => setState(() =>
                  _metode = 'Virtual Account (BCA, Mandiri, BRI, BNI)'),
            ),
            const SizedBox(height: 8),
            PaymentMethodCard(
              title: 'Gerai Retail (Indomaret / Alfamart)',
              subtitle: 'Bayar tunai di kasir dengan kode pembayaran.',
              icon: Icons.storefront_outlined,
              selected: _metode == 'Gerai Retail (Indomaret / Alfamart)',
              onTap: () => setState(
                  () => _metode = 'Gerai Retail (Indomaret / Alfamart)'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BookingBottomBar(
        label: 'Total Tagihan',
        amountText: formatRupiah(totalTagihan),
        buttonText: 'Bayar Sekarang →',
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => PaymentSuccessPage(
                kodeTransaksi: 'TRX-JN20261201-0914',
                tourTitle: widget.tourTitle,
                guestCount: widget.guestCount,
                departureDate: widget.departureDate,
                paymentMethod: _metode,
                totalPaid: totalTagihan,
                customerName: widget.customerName,
              ),
            ),
          );
        },
      ),
    );
  }
}
