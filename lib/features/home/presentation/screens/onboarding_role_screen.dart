import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/app_preferences.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../../../auth/presentation/screens/register_screen.dart';

class OnboardingRoleScreen extends StatefulWidget {
  const OnboardingRoleScreen({super.key});

  @override
  State<OnboardingRoleScreen> createState() => _OnboardingRoleScreenState();
}

class _OnboardingRoleScreenState extends State<OnboardingRoleScreen> {
  int _selectedRole = 0; // 0 = Wisatawan, 1 = Guide/Partner
  bool _gpsEnabled = true;
  bool _weatherEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Scrollable content
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 128),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProgressHeader(),
                    _buildPageTitle(),
                    _buildRoleCards(),
                    _buildSafetySection(),
                    _buildEcoPledgeCard(),
                  ],
                ),
              ),
            ),
            // Bottom fixed action bar
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  // ─── Progress Header: 3-Segment Stepper (Step 2 of 3) ───
  Widget _buildProgressHeader() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.progressTrack,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.progressInactive,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Page Title ───
  Widget _buildPageTitle() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tentukan Peran & Keamanan\nJelajah',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
              letterSpacing: -0.6,
              height: 32 / 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sesuaikan profil akun agar pengalaman\nberpetualangmu aman, legal, dan terarah.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textBody,
              height: 22.75 / 14,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Role Selection Cards ───
  Widget _buildRoleCards() {
    return Column(
      children: [
        _buildRoleCard(
          index: 0,
          title: 'Saya Wisatawan',
          badgeLabel: 'Rekomendasi Petualang',
          badgeIconPath: 'assets/icons/ic_fire.svg',
          badgeColor: const Color(0x2600A896),
          badgeTextColor: AppColors.primaryDark,
          iconPath: 'assets/icons/ic_person_traveler.svg',
          iconBgColor: const Color(0x2600A896),
          description:
              'Pesan tiket wisata & sewa guide lokal terverifikasi di\nseluruh Indonesia dengan jaminan kepastian jalur resmi.',
          features: [
            _FeatureItem('assets/icons/ic_ticket.svg', 'E-Tiket TN',
                AppColors.primaryDark),
            _FeatureItem('assets/icons/ic_shield.svg', 'Asuransi Pendakian',
                AppColors.primaryDark),
          ],
        ),
        const SizedBox(height: 16),
        _buildRoleCard(
          index: 1,
          title: 'Saya Guide / Partner',
          badgeLabel: 'Komunitas Pemandu',
          badgeIconPath: 'assets/icons/ic_community.svg',
          badgeColor: const Color(0xFFE2E7FF),
          badgeTextColor: AppColors.textBody,
          iconPath: 'assets/icons/ic_guide_partner.svg',
          iconBgColor: const Color(0x80B4EFD6),
          description:
              'Tawarkan jasa pemandu, kelola sertifikasi resmi\nHPI/APGI, atur portofolio ekspedisi, dan peroleh\npenghasilan resmi.',
          features: [
            _FeatureItem('assets/icons/ic_verify.svg', 'Verifikasi APGI/HPI',
                AppColors.textBody),
            _FeatureItem('assets/icons/ic_wallet.svg', 'Pencairan Instan',
                AppColors.textBody),
          ],
        ),
      ],
    );
  }

  Widget _buildRoleCard({
    required int index,
    required String title,
    required String badgeLabel,
    required String badgeIconPath,
    required Color badgeColor,
    required Color badgeTextColor,
    required String iconPath,
    required Color iconBgColor,
    required String description,
    required List<_FeatureItem> features,
  }) {
    final isSelected = _selectedRole == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedRole = index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment(-0.6, -0.8),
                  end: Alignment(0.6, 0.8),
                  colors: [Colors.white, Color(0xFFF2F3FF)],
                )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary,
                    spreadRadius: 2,
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon + Title + Badge
                Expanded(
                  child: Row(
                    children: [
                      // Avatar icon
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: iconBgColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            iconPath,
                            width: 16,
                            height: 23,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 3),
                            // Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 2),
                              decoration: BoxDecoration(
                                color: badgeColor,
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    badgeIconPath,
                                    width: 7,
                                    height: 11,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    badgeLabel,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: badgeTextColor,
                                      letterSpacing: 0.44,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Radio indicator
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : const Color(0xFFEAEDFF),
                    shape: BoxShape.circle,
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      isSelected
                          ? 'assets/icons/ic_radio_checked.svg'
                          : 'assets/icons/ic_radio_unchecked.svg',
                      width: 12,
                      height: 9,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Description
            Padding(
              padding: const EdgeInsets.only(left: 2, right: 8),
              child: Text(
                description,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBody,
                  height: 19.5 / 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Feature tags
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  for (int i = 0; i < features.length; i++) ...[
                    if (i > 0) ...[
                      const SizedBox(width: 4),
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(
                          color: Color(0xFFBBCAC5),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          features[i].iconPath,
                          width: 12,
                          height: 10,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          features[i].label,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: features[i].textColor,
                            letterSpacing: 0.44,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Safety & Permissions Section ───
  Widget _buildSafetySection() {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF006B5F).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/ic_lock.svg',
                    width: 12,
                    height: 15,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Izin & Keselamatan Jalur',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Section description
          Text(
            'Fitur keselamatan lapangan aktif otomatis untuk menjamin\nrespons cepat tim SAR dan mitigasi alam.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textBody,
              height: 16 / 12,
            ),
          ),
          const SizedBox(height: 12),
          // Toggle 1: GPS
          _buildToggleCard(
            iconPath: 'assets/icons/ic_gps.svg',
            iconBgColor: const Color(0x1A00A896),
            title: 'Izin Lokasi (GPS)',
            description:
                'Rekomendasi destinasi terdekat &\nnavigasi peta topo offline tanpa sinyal\nseluler.',
            badgeLabel: 'Penting saat di alam bebas',
            badgeIconPath: 'assets/icons/ic_important.svg',
            badgeColor: const Color(0x66B4EFD6),
            badgeTextColor: AppColors.primaryDeep,
            isEnabled: _gpsEnabled,
            onToggle: (val) => setState(() => _gpsEnabled = val),
          ),
          const SizedBox(height: 8),
          // Toggle 2: Weather
          _buildToggleCard(
            iconPath: 'assets/icons/ic_weather.svg',
            iconBgColor: const Color(0xFFFFDCC4),
            title: 'Notifikasi Cuaca & Jalur',
            description:
                'Peringatan dini cuaca BMKG dan\npembaruan buka-tutup kuota pos\npendakian Taman Nasional.',
            badgeLabel: 'Update Real-time',
            badgeIconPath: 'assets/icons/ic_realtime.svg',
            badgeColor: const Color(0xFFE2E7FF),
            badgeTextColor: AppColors.textBody,
            isEnabled: _weatherEnabled,
            onToggle: (val) => setState(() => _weatherEnabled = val),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleCard({
    required String iconPath,
    required Color iconBgColor,
    required String title,
    required String description,
    required String badgeLabel,
    required String badgeIconPath,
    required Color badgeColor,
    required Color badgeTextColor,
    required bool isEnabled,
    required ValueChanged<bool> onToggle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: iconBgColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        iconPath,
                        width: 17,
                        height: 17,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                          letterSpacing: 0.14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textBody,
                          height: 19.5 / 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Info badge
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: badgeColor,
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                badgeIconPath,
                                width: 12,
                                height: 10,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                badgeLabel,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: badgeTextColor,
                                  letterSpacing: 0.44,
                                ),
                              ),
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
          const SizedBox(width: 4),
          // Custom toggle switch
          GestureDetector(
            onTap: () => onToggle(!isEnabled),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 28,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: isEnabled
                    ? AppColors.primary
                    : const Color(0xFFDAE2FD),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: isEnabled
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Eco Pledge Card ───
  Widget _buildEcoPledgeCard() {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primaryLightBg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shield icon
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primaryDeep,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/ic_shield_check.svg',
                    width: 12,
                    height: 15,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Prinsip Zero Waste & Keselamatan',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDeep,
                      letterSpacing: 0.14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'JelajahNusa mendukung pelestarian alam\nnusantara, etika Leave No Trace, serta\npemberdayaan pemandu lokal bersertifikat.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.ecoBlockText,
                      height: 19.5 / 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Bottom Fixed Action Bar ───
  Widget _buildBottomBar() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.95),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Primary CTA: Sign Up
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () async {
                  // Tandai onboarding sudah selesai
                  await AppPreferences.setOnboardingDone();
                  if (!mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RegisterScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  elevation: 6,
                  shadowColor: Colors.black.withValues(alpha: 0.1),
                ),
                child: Text(
                  'Sign Up',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            // Sudah punya akun → ke Login
            TextButton(
              onPressed: () async {
                // Tandai onboarding selesai walau pilih login
                await AppPreferences.setOnboardingDone();
                if (!mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              style: TextButton.styleFrom(
                minimumSize: const Size(double.infinity, 44),
              ),
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textBody,
                  ),
                  children: [
                    const TextSpan(text: 'Sudah punya akun? '),
                    TextSpan(
                      text: 'Masuk Sekarang',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Tombol Kembali
            TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_rounded,
                size: 18,
                color: AppColors.textBody,
              ),
              label: Text(
                'Kembali',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBody,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureItem {
  final String iconPath;
  final String label;
  final Color textColor;

  const _FeatureItem(this.iconPath, this.label, this.textColor);
}
