import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/destination_widgets.dart';
import 'onboarding_role_screen.dart';

class OnboardingPreferenceScreen extends StatefulWidget {
  const OnboardingPreferenceScreen({super.key});

  @override
  State<OnboardingPreferenceScreen> createState() =>
      _OnboardingPreferenceScreenState();
}

class _OnboardingPreferenceScreenState
    extends State<OnboardingPreferenceScreen> {
  // Selected destinations
  final Set<int> _selectedDestinations = {0}; // Card 1 selected by default
  // Selected preferences
  final Set<int> _selectedPreferences = {0, 1}; // First 2 selected by default

  final List<DestinationData> _destinations = const [
    DestinationData(
      title: 'Malang & Bromo',
      category: 'Gunung & Savana',
      guideInfo: '120+ Guide Lokal',
      imagePath: 'assets/images/bromo.jpeg',
      iconPath: 'assets/icons/ic_location.svg',
    ),
    DestinationData(
      title: 'Labuan Bajo',
      category: 'Bahari & Nusa',
      guideInfo: '85+ Phinisi & Guide',
      imagePath: 'assets/images/labuan_bajo.jpeg',
      iconPath: 'assets/icons/ic_boat.svg',
    ),
    DestinationData(
      title: 'D.I. Yogyakarta',
      category: 'Budaya & Candi',
      guideInfo: '95+ Trip Budaya',
      imagePath: 'assets/images/yogyakarta.jpeg',
      iconPath: 'assets/icons/ic_temple.svg',
    ),
    DestinationData(
      title: 'Lombok &\nRinjani',
      category: 'Trek & Kaldera',
      guideInfo: '70+ Porter & Guide',
      imagePath: 'assets/images/lombok_rinjani.jpeg',
      iconPath: 'assets/icons/ic_trek.svg',
    ),
  ];

  final List<PreferencePillData> _preferences = const [
    PreferencePillData(
      label: 'Mendaki Gunung',
      iconPath: 'assets/icons/ic_mountain.svg',
    ),
    PreferencePillData(
      label: 'Wisata Pantai',
      iconPath: 'assets/icons/ic_beach.svg',
    ),
    PreferencePillData(
      label: 'Sewa Guide Lokal',
      iconPath: 'assets/icons/ic_guide.svg',
    ),
    PreferencePillData(
      label: 'Paket Bundling',
      iconPath: 'assets/icons/ic_bundle.svg',
    ),
    PreferencePillData(
      label: 'Open Trip',
      iconPath: 'assets/icons/ic_open_trip.svg',
    ),
  ];

  void _toggleDestination(int index) {
    setState(() {
      if (_selectedDestinations.contains(index)) {
        _selectedDestinations.remove(index);
      } else {
        _selectedDestinations.add(index);
      }
    });
  }

  void _togglePreference(int index) {
    setState(() {
      if (_selectedPreferences.contains(index)) {
        _selectedPreferences.remove(index);
      } else {
        _selectedPreferences.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Scrollable content
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 112),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProgressSection(),
                  _buildBrandBanner(),
                  _buildSearchBar(),
                  _buildSectionTitle(),
                  _buildDestinationGrid(),
                  _buildPreferencesSection(),
                  _buildEcoTrustBlock(),
                ],
              ),
            ),
            // Floating bottom CTA
            _buildBottomCTA(),
          ],
        ),
      ),
    );
  }

  /// Progress indicator: 3-segment progress bar (Step 1 of 3)
  Widget _buildProgressSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                  color: AppColors.progressInactive,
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

  /// Brand sub-hero banner with logo
  Widget _buildBrandBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.bannerBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            // Logo container
            Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 1,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo_jelajahnusa.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('JelajahNusa', style: AppTextStyles.brandTitle),
                  Text(
                    'Jelajahi Indahnya Nusantara Bersama Guide Lokal',
                    style: AppTextStyles.brandSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Search input bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9999),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF006B5F).withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              'assets/icons/ic_search.svg',
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(
                AppColors.textMuted,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Cari daerah, gunung, atau kepulauan...',
                style: AppTextStyles.searchHint,
              ),
            ),
            SvgPicture.asset(
              'assets/icons/ic_filter.svg',
              width: 15,
              height: 15,
              colorFilter: const ColorFilter.mode(
                AppColors.textMuted,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Section title: "Pilih Destinasi Impianmu" + selected count badge
  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Pilih Destinasi Impianmu',
                style: AppTextStyles.sectionTitle,
              ),
              const SizedBox(width: 8),
              // Selected count badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLightBg,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  '${_selectedDestinations.length} Dipilih',
                  style: AppTextStyles.selectedCountBadge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Tentukan kawasan jelajah pertama untuk kurasi rute,\nhomestay, dan pemandu lokal terverifikasi.',
            style: AppTextStyles.sectionSubtitle,
          ),
        ],
      ),
    );
  }

  /// 2x2 destination cards grid
  Widget _buildDestinationGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 4 / 5,
        ),
        itemCount: _destinations.length,
        itemBuilder: (context, index) {
          return DestinationCard(
            data: _destinations[index],
            isSelected: _selectedDestinations.contains(index),
            onTap: () => _toggleDestination(index),
          );
        },
      ),
    );
  }

  /// Preferences section with multi-select pills
  Widget _buildPreferencesSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Preferensi Petualangan',
                style: AppTextStyles.sectionHeading3,
              ),
              Text(
                'Min. 1 Pilihan',
                style: AppTextStyles.minLabel,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Pills wrapped layout
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: List.generate(
              _preferences.length,
              (index) => PreferencePill(
                data: _preferences[index],
                isSelected: _selectedPreferences.contains(index),
                onTap: () => _togglePreference(index),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Eco trust / community block
  Widget _buildEcoTrustBlock() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.primaryLightBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // Leaf icon circle
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primaryDeep,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/ic_leaf.svg',
                  width: 13,
                  height: 13,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '100% biaya guide disalurkan langsung ke\nkomunitas lokal di setiap jalur konservasi\nnusantara.',
                style: AppTextStyles.ecoText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Anchored floating bottom CTA
  Widget _buildBottomCTA() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: ClipRRect(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background.withValues(alpha: 0.95),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // CTA Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _selectedDestinations.isNotEmpty
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const OnboardingRoleScreen(),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black.withValues(alpha: 0.1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Next',
                        style: AppTextStyles.ctaButton,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Helper text
              Text(
                'Pilihan dapat diubah kapan saja di pengaturan akun',
                style: AppTextStyles.ctaHelper,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
