import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/app_preferences.dart';
import '../../../../shared/widgets/jelajah_navigation.dart';
import '../widgets/profile_widgets.dart';

/// Laman Profil (User Profile) matching Figma node `13:496`.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isGuideMode = false;
  bool _ewsEnabled = true;

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleLogout() async {
    await AppPreferences.clearAll();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  void _handleBottomNavTap(int index) {
    if (index == 3) return;
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/tickets');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/messages');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top + 64),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileIdentityCard(
                        onEditPhotoTap: () =>
                            _showInfoMessage('Ubah foto profil'),
                      ),
                      const SizedBox(height: 20),
                      ProfileModeSwitcherCard(
                        isGuideMode: _isGuideMode,
                        onToggle: (val) => setState(() => _isGuideMode = val),
                        onTermsTap: () => _showInfoMessage(
                            'Syarat Mitra: Sertifikasi HPI / APGI resmi'),
                      ),
                      const SizedBox(height: 20),
                      ProfileStatsCard(
                        onRedeemTap: () => _showInfoMessage(
                            '1.250 NusaPoints siap ditukar voucher trip'),
                      ),
                      const SizedBox(height: 20),
                      _buildActivitySection(),
                      const SizedBox(height: 20),
                      _buildSafetySection(),
                      const SizedBox(height: 20),
                      _buildPreferencesSection(),
                      const SizedBox(height: 24),
                      _buildLogoutAndFooter(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Sticky Glass Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: JelajahTopBar(
              title: 'Profil',
              titleFontSize: 20,
              onNotificationTap: () =>
                  _showInfoMessage('Tidak ada notifikasi baru'),
              onProfileTap: () {},
            ),
          ),
          // Sticky Glass Bottom Nav
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: JelajahBottomNav(
              currentIndex: 3,
              onTap: _handleBottomNavTap,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textBody,
          letterSpacing: 0.6,
          height: 16 / 12,
        ),
      ),
    );
  }

  Widget _buildSectionContainer(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildActivitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('AKTIVITAS SAYA'),
        const SizedBox(height: 6),
        _buildSectionContainer([
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_ticket.svg',
            iconWidth: 16.67,
            iconHeight: 13.33,
            title: 'Riwayat & E-Tiket Trip',
            subtitle: 'Tiket TN Komodo & Gn. Prau',
            pillText: '1 Aktif',
            onTap: () => Navigator.pushReplacementNamed(context, '/tickets'),
          ),
          const SizedBox(height: 2),
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_reviews.svg',
            iconWidth: 19.17,
            iconHeight: 15.83,
            title: 'Ulasan & Review Guide',
            subtitle: '5 ulasan dibagikan ke komunitas',
            onTap: () => _showInfoMessage('5 ulasan Anda telah dipublikasikan'),
          ),
          const SizedBox(height: 2),
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_checklist.svg',
            iconWidth: 16.67,
            iconHeight: 12.56,
            title: 'Checklist Perlengkapan',
            subtitle: 'Rinjani Ultralight 2024 (18 item)',
            onTap: () => _showInfoMessage('Checklist Perlengkapan: 18 item'),
          ),
        ]),
      ],
    );
  }

  Widget _buildSafetySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'KESELAMATAN & KONTAK DARURAT',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBody,
                    letterSpacing: 0.6,
                    height: 16 / 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/ic_prof_sar_shield.svg',
                    width: 9.33,
                    height: 11.67,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Terproteksi SAR',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                      letterSpacing: 0.44,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        _buildSectionContainer([
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_sos.svg',
            iconWidth: 20,
            iconHeight: 15,
            iconBgColor: AppColors.redSoftBg.withValues(alpha: 0.4),
            title: 'Kontak Darurat Keluarga',
            subtitle: '2 Nomor Terhubung • SOS Otomatis',
            onTap: () => _showInfoMessage('2 nomor kontak darurat aktif'),
          ),
          const SizedBox(height: 2),
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_medical.svg',
            iconWidth: 16.67,
            iconHeight: 16.67,
            iconBgColor: AppColors.primaryLight,
            title: 'Data Medis & Riwayat Alergi',
            subtitle: 'Gol. Darah O+ • Siaga Hipotermia',
            onTap: () => _showInfoMessage('Gol. Darah O+ • Siaga Hipotermia'),
          ),
        ]),
      ],
    );
  }

  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('AKUN & PREFERENSI'),
        const SizedBox(height: 6),
        _buildSectionContainer([
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_region.svg',
            iconWidth: 16.67,
            iconHeight: 16.67,
            title: 'Bahasa & Wilayah Favorit',
            subtitle: 'Indonesia • Jawa Timur & Flores',
            onTap: () =>
                _showInfoMessage('Bahasa: Indonesia • Wilayah: Jatim & Flores'),
          ),
          const SizedBox(height: 2),
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_ews.svg',
            iconWidth: 16.67,
            iconHeight: 17.5,
            title: 'Peringatan Cuaca & EWS',
            subtitle: 'BMKG & PVMBG Real-time',
            onTap: () => setState(() => _ewsEnabled = !_ewsEnabled),
            trailingWidget: GestureDetector(
              onTap: () => setState(() => _ewsEnabled = !_ewsEnabled),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 44,
                height: 24,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: _ewsEnabled
                      ? AppColors.primaryDark
                      : AppColors.chipMutedBg,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  alignment: _ewsEnabled
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 2),
          ProfileMenuRow(
            iconPath: 'assets/icons/ic_prof_help.svg',
            iconWidth: 15,
            iconHeight: 15,
            title: 'Pusat Bantuan & Konservasi',
            subtitle: 'Panduan Leave No Trace & FAQ',
            onTap: () => _showInfoMessage('Pusat Bantuan & Konservasi'),
          ),
        ]),
      ],
    );
  }

  Widget _buildLogoutAndFooter() {
    return Column(
      children: [
        InkWell(
          onTap: _handleLogout,
          borderRadius: BorderRadius.circular(9999),
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9999),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 1,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/icons/ic_prof_logout.svg',
                  width: 15,
                  height: 15,
                ),
                const SizedBox(width: 8),
                Text(
                  'Keluar dari Akun',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.errorRed,
                    letterSpacing: 0.14,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.bannerBg,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🇮🇩', style: TextStyle(fontSize: 13)),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  'JelajahNusa v1.2.0 • Karya Generasi Lestari',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textBody,
                    letterSpacing: 0.44,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Kementerian Lingkungan Hidup & Kehutanan Mitra Resmi',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
