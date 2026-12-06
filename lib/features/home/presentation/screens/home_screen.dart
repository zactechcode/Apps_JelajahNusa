import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/jelajah_navigation.dart';
import '../../../booking/presentation/screens/tour_description_screen.dart';
import '../widgets/home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedRegion = 'Malang & Bromo';
  int _selectedCategoryIndex = 0;
  bool _isFeaturedBookmarked = false;

  final List<String> _regions = const [
    'Malang & Bromo',
    'Labuan Bajo',
    'Lombok & Rinjani',
    'Banyuwangi & Ijen',
    'Nusa Penida, Bali',
  ];

  final List<({String? emoji, String label})> _categories = const [
    (emoji: null, label: 'Semua'),
    (emoji: '🌋', label: 'Gunung'),
    (emoji: '🏖️', label: 'Pantai'),
    (emoji: '🧭', label: 'Tour Guide'),
    (emoji: '📦', label: 'Paket Bundling'),
    (emoji: '👥', label: 'Open Trip'),
  ];

  final List<HomeDestinationItem> _destinations = const [
    HomeDestinationItem(
      title: 'Gunung Rinjani',
      location: 'Lombok, NTB',
      category: 'Gunung',
      categoryEmoji: '🌋',
      categoryColor: AppColors.primaryDark,
      rating: '4.9',
      imagePath: 'assets/images/dest_rinjani.png',
      badgeText: 'Tantangan Berat • 3.726 mdpl',
      badgeIconPath: 'assets/icons/ic_home_difficulty.svg',
      badgeIconWidth: 11.92,
      badgeIconHeight: 9.75,
      badgeBgColor: AppColors.redSoftBg,
      badgeTextColor: AppColors.redDeepText,
      priceLabel: 'Tiket Masuk',
      priceValue: 'Rp 5rb - 150rb',
    ),
    HomeDestinationItem(
      title: 'Pantai Kelingking',
      location: 'Nusa Penida, Bali',
      category: 'Pantai',
      categoryEmoji: '🏖️',
      categoryColor: AppColors.primary,
      rating: '4.8',
      imagePath: 'assets/images/dest_kelingking.png',
      badgeText: 'Ombak Sedang • Tebing T-Rex',
      badgeIconPath: 'assets/icons/ic_home_wave.svg',
      badgeIconWidth: 10.83,
      badgeIconHeight: 9.75,
      badgeBgColor: AppColors.primaryLight,
      badgeTextColor: AppColors.ecoBlockText,
      priceLabel: 'Retribusi',
      priceValue: 'Rp 25.000',
      priceUnit: '/ tiket',
    ),
    HomeDestinationItem(
      title: 'Kawah Ijen',
      location: 'Banyuwangi, Jatim',
      category: 'Gunung',
      categoryEmoji: '🌋',
      categoryColor: AppColors.primaryDark,
      rating: '4.9',
      imagePath: 'assets/images/dest_ijen.png',
      badgeText: 'Blue Fire Fenomenal',
      badgeIconPath: 'assets/icons/ic_home_fire.svg',
      badgeIconWidth: 8.67,
      badgeIconHeight: 10.29,
      badgeBgColor: AppColors.mintBright,
      badgeTextColor: Color(0xFF00201C),
      priceLabel: 'Tiket Masuk',
      priceValue: 'Rp 15.000',
      priceUnit: '/ tiket',
    ),
  ];

  final List<HomeGuideItem> _guides = const [
    HomeGuideItem(
      name: 'Cak Subur Bromo',
      avatarPath: 'assets/images/guide_cak_subur.png',
      badgeLabel: 'HPI Terverifikasi',
      badgeBgColor: AppColors.primaryLight,
      badgeTextColor: AppColors.ecoBlockText,
      rating: '5.0',
      reviewCount: '184',
      specialty: 'Spesialis Jeep & Trekking Bromo',
      languages: 'ID, EN',
      price: 'Rp 250rb',
      ctaLabel: 'Hubungi Cak Subur',
    ),
    HomeGuideItem(
      name: 'Rinjani Guide Team',
      avatarPath: 'assets/images/guide_rinjani.png',
      badgeLabel: 'APGI Certified',
      badgeBgColor: AppColors.primary,
      badgeTextColor: Colors.white,
      rating: '4.9',
      reviewCount: '98',
      specialty: 'Spesialis Senaru - Sembalun',
      languages: 'ID, EN',
      price: 'Rp 350rb',
      ctaLabel: 'Konsultasi Jalur',
    ),
    HomeGuideItem(
      name: 'Bli Wayan Penida',
      avatarPath: 'assets/images/guide_wayan.png',
      badgeLabel: 'HPI Terverifikasi',
      badgeBgColor: AppColors.primaryLight,
      badgeTextColor: AppColors.ecoBlockText,
      rating: '4.9',
      reviewCount: '112',
      specialty: 'Guide Snorkeling Manta Bay',
      languages: 'ID, EN',
      price: 'Rp 200rb',
      ctaLabel: 'Hubungi Bli Wayan',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showRegionPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pilih Wilayah Jelajah',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                ..._regions.map((region) {
                  final selected = region == _selectedRegion;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.location_on_rounded,
                      color:
                          selected ? AppColors.primaryDark : AppColors.textMuted,
                    ),
                    title: Text(
                      region,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: AppColors.textDark,
                      ),
                    ),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded,
                            color: AppColors.primaryDark)
                        : null,
                    onTap: () {
                      setState(() => _selectedRegion = region);
                      Navigator.pop(ctx);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _handleBottomNavTap(int index) {
    if (index == 0) return;
    if (index == 1) {
      Navigator.pushReplacementNamed(context, '/tickets');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/messages');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  void _openTourDetail({
    required String title,
    required int pricePerPerson,
    required String imagePath,
    required String locationText,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TourDescriptionPage(
          title: title,
          pricePerPerson: pricePerPerson,
          imagePath: imagePath,
          locationText: locationText,
        ),
      ),
    );
  }

  int _destinationBasePrice(String title) {
    if (title.contains('Rinjani')) return 150000;
    if (title.contains('Kelingking')) return 25000;
    if (title.contains('Ijen')) return 15000;
    return 350000;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Scrollable main content
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Space beneath sticky top header (64 + status bar padding)
                SizedBox(height: MediaQuery.of(context).padding.top + 64),
                _buildGreetingAndSearchSection(),
                _buildWeatherAlertSection(),
                _buildCategoryChips(),
                _buildFeaturedComboSection(),
                _buildPopularDestinationsSection(),
                _buildVerifiedGuidesSection(),
                _buildEcoPledgeBanner(),
              ],
            ),
          ),
          // Sticky Glass Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: JelajahTopBar(
              title: 'Beranda',
              titleFontSize: 20,
              onNotificationTap: () =>
                  _showInfoMessage('Tidak ada notifikasi baru'),
              onProfileTap: () =>
                  Navigator.pushReplacementNamed(context, '/profile'),
            ),
          ),
          // Sticky Glass Bottom Nav
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: JelajahBottomNav(
              currentIndex: 0,
              onTap: _handleBottomNavTap,
            ),
          ),
        ],
      ),
    );
  }

  /// Section 1: Regional Hub, Greeting, Search & Filter
  Widget _buildGreetingAndSearchSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Personal greeting
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'Halo, Jeki\nPetualang!',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                              letterSpacing: -0.5,
                              height: 28 / 20,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          '🌲',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Siap jelajah ke mana\nhari ini?',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 16 / 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Regional selector pill
              InkWell(
                onTap: _showRegionPicker,
                borderRadius: BorderRadius.circular(9999),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 40),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.bannerBg,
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/ic_home_pin.svg',
                        width: 12,
                        height: 15,
                      ),
                      const SizedBox(width: 6),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 115),
                        child: Text(
                          _selectedRegion,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            letterSpacing: 0.24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      SvgPicture.asset(
                        'assets/icons/ic_home_chevron_down.svg',
                        width: 8,
                        height: 4.93,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Search & Filter controls
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    children: [
                      SvgPicture.asset(
                        'assets/icons/ic_home_search.svg',
                        width: 16.5,
                        height: 16.5,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textDark,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Cari gunung, pantai, guide...',
                            hintStyle: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textBody.withValues(alpha: 0.7),
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => _showInfoMessage('Filter pencarian'),
                borderRadius: BorderRadius.circular(9999),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/ic_home_filter.svg',
                      width: 16.5,
                      height: 16.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Section 2: Trail Status & Weather Alert Widget (BMKG LIVE)
  Widget _buildWeatherAlertSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: InkWell(
        onTap: () =>
            _showInfoMessage('Info BMKG: Jalur Cemoro Lawang buka & kondusif'),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.primaryLight,
                AppColors.progressTrack,
                AppColors.bannerBg,
              ],
              stops: [0.0, 0.5, 1.0],
            ),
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
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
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
                    'assets/icons/ic_home_weather.svg',
                    width: 22,
                    height: 21.25,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryDark,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'BMKG LIVE',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            'Bromo 14°C • Cerah',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                              letterSpacing: 0.24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Jalur Cemoro Lawang Buka & Kondusif',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.ecoBlockText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Detail',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                      letterSpacing: 0.24,
                    ),
                  ),
                  const SizedBox(width: 2),
                  SvgPicture.asset(
                    'assets/icons/ic_home_chevron_right.svg',
                    width: 4.93,
                    height: 8,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Section 3: Horizontal Category Chips
  Widget _buildCategoryChips() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          itemCount: _categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final item = _categories[index];
            final isSelected = _selectedCategoryIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategoryIndex = index),
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryDark : Colors.white,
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (item.emoji != null) ...[
                      Text(
                        item.emoji!,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      item.label,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w600,
                        color: isSelected ? Colors.white : AppColors.textDark,
                        letterSpacing: 0.24,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Section 4: Featured Combo Package Hero Card
  Widget _buildFeaturedComboSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: FeaturedComboCard(
        isBookmarked: _isFeaturedBookmarked,
        onBookmarkTap: () {
          setState(() => _isFeaturedBookmarked = !_isFeaturedBookmarked);
        },
        onOrderTap: () => _openTourDetail(
          title: 'Bromo Sunrise + Guide Jeep + Tiket TNBTS',
          pricePerPerson: 350000,
          imagePath: 'assets/images/featured_bromo.png',
          locationText: 'Taman Nasional Bromo Tengger Semeru, Jatim',
        ),
      ),
    );
  }

  /// Section 5: Popular Nature Destinations Carousel
  Widget _buildPopularDestinationsSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Destinasi Populer',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                          letterSpacing: -0.5,
                          height: 28 / 20,
                        ),
                      ),
                      Text(
                        'Jelajahi lanskap alam paling ikonik',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textBody,
                          height: 16 / 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _showInfoMessage('Menampilkan semua destinasi'),
                  child: Text(
                    'Lihat Semua',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                      letterSpacing: 0.24,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 316,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _destinations.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final dest = _destinations[index];
                return HomeDestinationCarouselCard(
                  item: dest,
                  onTap: () => _openTourDetail(
                    title: dest.title,
                    pricePerPerson: _destinationBasePrice(dest.title),
                    imagePath: dest.imagePath,
                    locationText: dest.location,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Section 6: Verified Local Guides Carousel
  Widget _buildVerifiedGuidesSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Pemandu Lokal Terverifikasi',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                          letterSpacing: -0.5,
                          height: 28 / 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => _showInfoMessage('Cari Pemandu Lokal'),
                      child: Text(
                        'Cari Guide',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                          letterSpacing: 0.24,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Berlisensi HPI / APGI & paham jalur konservasi ramah lingkungan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textBody,
                    height: 16 / 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 229,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _guides.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final guide = _guides[index];
                return HomeGuideCarouselCard(
                  guide: guide,
                  onContactTap: () => Navigator.pushNamed(context, '/chat'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Section 7: Eco Pledge Banner
  Widget _buildEcoPledgeBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.progressTrack,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/ic_home_eco.svg',
                  width: 20.58,
                  height: 23.29,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pariwisata Bebas Sampah 100%',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                      letterSpacing: 0.14,
                      height: 18 / 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Setiap pemesanan trip mendonasikan Rp 10.000 untuk aksi bersih jalur konservasi.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textBody,
                      height: 16 / 12,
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
}
