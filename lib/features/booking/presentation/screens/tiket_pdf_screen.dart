import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_helpers.dart';

/// E-Tiket Resmi (PDF) (dari Cholid).
class TiketScreen extends StatelessWidget {
  const TiketScreen({super.key});

  Future<void> _downloadPdf(BuildContext context) async {
    showToast(context, 'Menyiapkan E-Tiket PDF...');
    try {
      final doc = pw.Document();

      pw.Widget row(String l, String v) => pw.Padding(
            padding: const pw.EdgeInsets.symmetric(vertical: 4),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(l,
                    style: const pw.TextStyle(
                        fontSize: 10, color: PdfColors.grey700)),
                pw.Text(v,
                    style: pw.TextStyle(
                        fontSize: 10, fontWeight: pw.FontWeight.bold)),
              ],
            ),
          );

      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a5,
          margin: const pw.EdgeInsets.all(28),
          build: (ctx) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('BALAI BESAR TNBTS',
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.Text('Bromo Tengger Semeru',
                  style: const pw.TextStyle(
                      fontSize: 10, color: PdfColors.grey700)),
              pw.SizedBox(height: 14),
              pw.Divider(),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.BarcodeWidget(
                  barcode: pw.Barcode.code128(),
                  data: 'JN-BRM-2026-0021',
                  width: 240,
                  height: 60,
                  drawText: false,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Center(
                child: pw.Text('BOOKING REF: JN-BRM-2026-0021',
                    style: pw.TextStyle(
                        fontSize: 10, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 10),
              pw.Divider(),
              row('Nama Pemesan', 'Muhammad Ricky Pramana'),
              row('Destinasi', 'TNBTS Sunrise + Jeep Tour'),
              row('Jeep & Berkumpul', 'Pos Sukapura (Cemoro Lawang)'),
              row('Tanggal Kunjungan', 'Sabtu, 24 Oktober 2026'),
              row('Jumlah Peserta', '2 Orang (Wisatawan Domestik)'),
              pw.SizedBox(height: 14),
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  color: PdfColors.teal50,
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Center(
                  child: pw.Text('TERVERIFIKASI SISTEM ELEKTRONIK TNBTS',
                      style: pw.TextStyle(
                          fontSize: 8,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.teal800)),
                ),
              ),
            ],
          ),
        ),
      );

      final bytes = await doc.save();
      await Printing.sharePdf(
        bytes: bytes,
        filename: 'E-Tiket-JN-BRM-2026-0021.pdf',
      );
    } catch (e) {
      if (context.mounted) showToast(context, 'Gagal membuat PDF: $e');
    }
  }

  void _showShareSheet(BuildContext context) {
    const msg =
        'E-Tiket JelajahNusa - Booking Ref JN-BRM-2026-0021 | TNBTS Sunrise + Jeep Tour | Sabtu, 24 Oktober 2026 | 2 Orang';
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.green),
              title: const Text('WhatsApp'),
              onTap: () {
                Navigator.pop(sheetContext);
                openUrl(
                  context,
                  Uri.parse('https://wa.me/?text=${Uri.encodeComponent(msg)}'),
                );
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.email_outlined, color: AppColors.teal),
              title: const Text('Email'),
              onTap: () {
                Navigator.pop(sheetContext);
                openUrl(
                  context,
                  Uri.parse(
                    'mailto:?subject=${Uri.encodeComponent('E-Tiket JelajahNusa')}&body=${Uri.encodeComponent(msg)}',
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined),
              title: const Text('Bagikan file PDF'),
              onTap: () {
                Navigator.pop(sheetContext);
                _downloadPdf(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context, 'E-Tiket Resmi (PDF)'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BALAI BESAR TNBTS',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              color: AppColors.tealDark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Bromo Tengger Semeru',
                            style: TextStyle(
                                fontSize: 11, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.tealLight,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.forest,
                          color: AppColors.teal, size: 20),
                    ),
                  ],
                ),
                const Divider(height: 24),
                SizedBox(
                  height: 64,
                  width: double.infinity,
                  child: CustomPaint(painter: _BarcodePainter()),
                ),
                const SizedBox(height: 8),
                const Text(
                  'BOOKING REF: JN-BRM-2026-0021',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Divider(height: 24),
                const _InfoRow('Nama Pemesan', 'Muhammad Ricky Pramana'),
                const _InfoRow('Destinasi', 'TNBTS Sunrise + Jeep Tour'),
                const _InfoRow(
                    'Jeep & Berkumpul', 'Pos Sukapura (Cemoro Lawang)'),
                const _InfoRow('Tanggal Kunjungan', 'Sabtu, 24 Oktober 2026'),
                const _InfoRow('Jumlah Peserta', '2 Orang (Wisatawan Domestik)'),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.tealLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified, size: 14, color: AppColors.teal),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'TERVERIFIKASI SISTEM ELEKTRONIK TNBTS',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: AppColors.teal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
              ),
              onPressed: () => _downloadPdf(context),
              child: const Text(
                'Unduh E-Tiket PDF',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: const BorderSide(color: Color(0xFFD1D5DB)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
              ),
              onPressed: () => _showShareSheet(context),
              child: const Text('Bagikan ke WhatsApp / Email'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const pattern = [
      2, 1, 3, 1, 2, 1, 1, 3, 2, 1, 2, 3, 1, 1, 2, 2, 1, 3, 1, 2,
      1, 2, 3, 1, 1, 2, 1, 3, 2, 1, 1, 2, 3, 1, 2, 1, 1, 3, 2, 1,
      2, 1, 3, 1, 2, 2, 1, 1, 3, 1,
    ];
    final total = pattern.fold<int>(0, (a, b) => a + b);
    final unit = size.width / total;
    final paint = Paint()..color = Colors.black87;
    double x = 0;
    bool isBar = true;
    for (final w in pattern) {
      if (isBar) {
        canvas.drawRect(Rect.fromLTWH(x, 0, w * unit, size.height), paint);
      }
      x += w * unit;
      isBar = !isBar;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
