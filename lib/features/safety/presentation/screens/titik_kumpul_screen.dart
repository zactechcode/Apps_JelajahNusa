import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_helpers.dart';

/// Panduan Titik Kumpul (dari Cholid).
class TitikKumpulScreen extends StatelessWidget {
  const TitikKumpulScreen({super.key});

  static const LatLng _pos = LatLng(-7.9425, 112.9530);

  BoxDecoration get _cardStyle => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBgMuted,
      appBar: buildAppBar(context, 'Panduan Titik Kumpul'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Peta asli (OpenStreetMap)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 190,
              child: FlutterMap(
                options: const MapOptions(
                  initialCenter: _pos,
                  initialZoom: 14,
                  interactionOptions: InteractionOptions(
                    flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                  ),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.apps_jelajahnusa',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _pos,
                        width: 170,
                        height: 60,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.teal,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Text(
                                'Pos 1 Cemoro Lawang',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.location_on,
                              color: AppColors.teal,
                              size: 30,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Kartu lokasi pos
          Container(
            padding: const EdgeInsets.all(14),
            decoration: _cardStyle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pos Retribusi Sukapura / Cemoro Lawang',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Jl. Raya Bromo, Ngadisari, Sukapura, Probolinggo. '
                  'Kumpul pukul 02:30 WIB dini hari.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.tealLight,
                      foregroundColor: AppColors.teal,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => openUrl(
                      context,
                      Uri.parse(
                        'https://www.google.com/maps/search/?api=1&query=-7.9425,112.9530',
                      ),
                    ),
                    child: const Text('Buka Navigasi Google Maps  →'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Kartu guide
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.of(context).pushNamed('/chat'),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: _cardStyle,
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mas Rian (Jeep Biru #42)',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Toyota Land Cruiser • N 1982 WZ',
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 12),
                        ),
                        SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.circle, size: 8, color: Colors.green),
                            SizedBox(width: 6),
                            Text(
                              'Standby di lokasi parkir',
                              style:
                                  TextStyle(color: Colors.green, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () =>
                        openUrl(context, Uri.parse('tel:+6281234567890')),
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.teal,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.phone,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Tips
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.orangeLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFF5D9B5)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tips Persiapan Titik Kumpul:',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: Color(0xFF9A4F16),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  '1. Suhu dini hari bisa turun 5-10°C, kenakan jaket tebal.\n'
                  '2. Tunjukkan QR pass saat memasuki pintu gerbang utama.',
                  style: TextStyle(fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
