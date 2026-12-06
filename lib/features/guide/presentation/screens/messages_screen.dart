import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/jelajah_navigation.dart';
import '../widgets/message_widgets.dart';

/// Laman Pesan (Messages Hub) matching Figma node `13:513`.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0;
  String _searchQuery = '';
  bool _markedAllRead = false;

  final List<String> _tabs = const [
    'Semua Pesan',
    'Guide & Porter',
    'Grup Open Trip',
    'Bantuan CS & Ranger',
  ];

  final List<MessageConversationData> _conversations = const [
    MessageConversationData(
      name: 'Rian Santoso',
      time: '10:42 WIB',
      tagLabel: 'Jadwal: 24 Okt',
      tagBgColor: AppColors.primaryLight,
      tagTextColor: AppColors.emeraldDarkText,
      subtitleMeta: '• Guide Bromo',
      messagePreview:
          'Jangan lupa bawa jaket windbreaker dan sarung tangan tebal ya mas!',
      avatarImagePath: 'assets/images/msg_guide_rian.png',
      showOnlineDot: true,
      showVerifiedIcon: true,
      unreadCount: 2,
      category: MessageCategory.guidePorter,
      opensLiveChat: true,
    ),
    MessageConversationData(
      name: 'Open Trip Kawah Ijen & Baluran',
      time: '08:15 WIB',
      tagLabel: 'Grup Aktif',
      tagBgColor: AppColors.mintBright,
      tagTextColor: AppColors.mintDeepText,
      subtitleMeta: '• 12 Peserta',
      messageSenderPrefix: 'Andi:',
      messagePreview: 'Kita kumpul di stasiun Banyuwangi jam berapa?',
      iconPath: 'assets/icons/ic_msg_group.svg',
      iconWidth: 26,
      iconHeight: 13,
      avatarBgColor: AppColors.primaryLight,
      groupMemberBadge: '12',
      unreadCount: 5,
      category: MessageCategory.openTrip,
    ),
    MessageConversationData(
      name: 'Kang Asep • Porter Rinjani',
      time: 'Kemarin',
      tagLabel: 'Gunung Rinjani',
      tagBgColor: AppColors.chipMutedBg,
      tagTextColor: AppColors.textBody,
      subtitleMeta: '',
      messagePreview: 'Baik mas, tenda dome kapasitas 4 sudah saya siapkan.',
      avatarImagePath: 'assets/images/msg_porter_asep.png',
      smallBadgeIconPath: 'assets/icons/ic_msg_porter_badge.svg',
      showReadTicks: true,
      unreadCount: 0,
      category: MessageCategory.guidePorter,
    ),
    MessageConversationData(
      name: 'Customer Support & Ranger TNBTS',
      time: '22 Okt',
      tagLabel: 'Resmi',
      tagBgColor: AppColors.primaryLight,
      tagTextColor: AppColors.emeraldDarkText,
      subtitleMeta: '• Balai Konservasi',
      messagePreview:
          'Simaksi pendakian Anda telah tervalidasi resmi oleh Balai Besar TNBTS.',
      iconPath: 'assets/icons/ic_msg_ranger.svg',
      iconWidth: 20,
      iconHeight: 18,
      avatarBgColor: AppColors.primaryLight,
      showOnlineDot: true,
      unreadCount: 0,
      category: MessageCategory.csRanger,
    ),
  ];

  List<MessageConversationData> get _filteredConversations {
    return _conversations.where((item) {
      final matchesTab = switch (_selectedFilterIndex) {
        0 => true,
        1 => item.category == MessageCategory.guidePorter,
        2 => item.category == MessageCategory.openTrip,
        3 => item.category == MessageCategory.csRanger,
        _ => true,
      };
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.messagePreview.toLowerCase().contains(q) ||
          item.tagLabel.toLowerCase().contains(q);
      return matchesTab && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _handleBottomNavTap(int index) {
    if (index == 2) return;
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/tickets');
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleList = _filteredConversations;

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
                _buildSearchAndFilterRow(),
                _buildFilterTabs(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      PinnedTripCoordCard(
                        onOpenChatTap: () =>
                            Navigator.pushNamed(context, '/chat'),
                        onLocationTap: () =>
                            Navigator.pushNamed(context, '/titik-kumpul'),
                      ),
                      const SizedBox(height: 24),
                      _buildListHeader(),
                      const SizedBox(height: 12),
                      if (visibleList.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            'Tidak ada percakapan yang cocok dengan pencarian.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                        )
                      else
                        ...visibleList.map((item) {
                          final displayItem = _markedAllRead
                              ? MessageConversationData(
                                  name: item.name,
                                  time: item.time,
                                  tagLabel: item.tagLabel,
                                  tagBgColor: item.tagBgColor,
                                  tagTextColor: item.tagTextColor,
                                  subtitleMeta: item.subtitleMeta,
                                  messagePreview: item.messagePreview,
                                  messageSenderPrefix: item.messageSenderPrefix,
                                  avatarImagePath: item.avatarImagePath,
                                  iconPath: item.iconPath,
                                  iconWidth: item.iconWidth,
                                  iconHeight: item.iconHeight,
                                  avatarBgColor: item.avatarBgColor,
                                  showOnlineDot: item.showOnlineDot,
                                  showVerifiedIcon: item.showVerifiedIcon,
                                  smallBadgeIconPath: item.smallBadgeIconPath,
                                  groupMemberBadge: item.groupMemberBadge,
                                  showReadTicks: item.showReadTicks,
                                  unreadCount: 0,
                                  category: item.category,
                                  opensLiveChat: item.opensLiveChat,
                                )
                              : item;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: ConversationListItem(
                              item: displayItem,
                              onTap: () {
                                if (item.opensLiveChat) {
                                  Navigator.pushNamed(context, '/chat');
                                } else {
                                  _showInfoMessage(
                                      'Membuka percakapan ${item.name}');
                                }
                              },
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Sticky Top Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: JelajahTopBar(
              title: 'Pesan',
              titleFontSize: 20,
              actionIconPath: 'assets/icons/ic_msg_header_help.svg',
              actionIconWidth: 16.5,
              actionIconHeight: 16.5,
              onNotificationTap: () =>
                  _showInfoMessage('Pusat Koordinasi & Bantuan Guide'),
              onProfileTap: () =>
                  Navigator.pushReplacementNamed(context, '/profile'),
            ),
          ),
          // Sticky Bottom Nav
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: JelajahBottomNav(
              currentIndex: 2,
              onTap: _handleBottomNavTap,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilterRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9999),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F4C3A).withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/ic_msg_search.svg',
                    width: 16.5,
                    height: 16.5,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) => setState(() => _searchQuery = val),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDark,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Cari nama guide, porter, atau grup trip...',
                        hintStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textMuted,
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
            onTap: () => _showInfoMessage('Filter percakapan'),
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F4C3A).withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/ic_msg_filter.svg',
                  width: 16.5,
                  height: 16.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _tabs.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final isSelected = _selectedFilterIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedFilterIndex = index),
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryDark : Colors.white,
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F4C3A).withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _tabs[index],
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : AppColors.textDark,
                        letterSpacing: 0.24,
                      ),
                    ),
                    if (index == 0) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.2)
                              : AppColors.bannerBg,
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          _markedAllRead ? '0' : '3',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color:
                                isSelected ? Colors.white : AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildListHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            'Pesan Terbaru',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
              height: 28 / 20,
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            setState(() => _markedAllRead = true);
            _showInfoMessage('Semua pesan ditandai sudah dibaca');
          },
          child: Text(
            'Tandai Dibaca',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
              letterSpacing: 0.24,
            ),
          ),
        ),
      ],
    );
  }
}
