import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

enum MessageCategory {
  guidePorter,
  openTrip,
  csRanger,
}

class MessageConversationData {
  final String name;
  final String time;
  final String tagLabel;
  final Color tagBgColor;
  final Color tagTextColor;
  final String subtitleMeta;
  final String messagePreview;
  final String? messageSenderPrefix;
  final String? avatarImagePath;
  final String? iconPath;
  final double? iconWidth;
  final double? iconHeight;
  final Color? avatarBgColor;
  final bool showOnlineDot;
  final bool showVerifiedIcon;
  final String? smallBadgeIconPath;
  final String? groupMemberBadge;
  final bool showReadTicks;
  final int unreadCount;
  final MessageCategory category;
  final bool opensLiveChat;

  const MessageConversationData({
    required this.name,
    required this.time,
    required this.tagLabel,
    required this.tagBgColor,
    required this.tagTextColor,
    required this.subtitleMeta,
    required this.messagePreview,
    this.messageSenderPrefix,
    this.avatarImagePath,
    this.iconPath,
    this.iconWidth,
    this.iconHeight,
    this.avatarBgColor,
    this.showOnlineDot = false,
    this.showVerifiedIcon = false,
    this.smallBadgeIconPath,
    this.groupMemberBadge,
    this.showReadTicks = false,
    this.unreadCount = 0,
    required this.category,
    this.opensLiveChat = false,
  });
}

/// Pinned active trip coordination card matching Figma `23:1885`.
class PinnedTripCoordCard extends StatelessWidget {
  final VoidCallback onOpenChatTap;
  final VoidCallback onLocationTap;

  const PinnedTripCoordCard({
    super.key,
    required this.onOpenChatTap,
    required this.onLocationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.15),
            Colors.white,
            Colors.white,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Urgency Badge + Pin
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.amberSoftBg,
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/ic_msg_urgency.svg',
                        width: 12.5,
                        height: 13.75,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Trip Terdekat: Besok, 03:00 WIB • Bromo Sunrise',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.amberDeepText,
                            letterSpacing: 0.44,
                            height: 14 / 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SvgPicture.asset(
                'assets/icons/ic_msg_pin_badge.svg',
                width: 10,
                height: 16.67,
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Guide Avatar + Quote Bubble
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 52,
                height: 52,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/msg_guide_rian_pinned.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/ic_msg_verified_circle.svg',
                            width: 12.83,
                            height: 12.25,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Rian Santoso',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            height: 24 / 18,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          child: Text(
                            'HPI Bromo',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: AppColors.emeraldDarkText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: RichText(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: AppColors.textBody,
                            height: 16 / 12,
                          ),
                          children: [
                            TextSpan(
                              text: 'Mas Rian: ',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textDark,
                              ),
                            ),
                            const TextSpan(
                              text:
                                  '"Meeting point di Indomaret Cemoro Lawang ya, bawa jaket penahan angin dingin!"',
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
          const SizedBox(height: 12),
          // Action bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: onLocationTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/ic_msg_location.svg',
                          width: 9.33,
                          height: 13.33,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Cemoro Lawang,\nNgadisari',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                              letterSpacing: 0.44,
                              height: 14 / 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                onTap: onOpenChatTap,
                borderRadius: BorderRadius.circular(9999),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.errorRed,
                    borderRadius: BorderRadius.circular(9999),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Buka Chat &\nPeta',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.24,
                          height: 15 / 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        'assets/icons/ic_msg_arrow_white.svg',
                        width: 4.93,
                        height: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Conversation thread card matching Figma `23:1926`, `23:1950`, `23:1972`, `23:1992`.
class ConversationListItem extends StatelessWidget {
  final MessageConversationData item;
  final VoidCallback onTap;

  const ConversationListItem({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUnread = item.unreadCount > 0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F4C3A).withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar + status badge
            SizedBox(
              width: 50,
              height: 50,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: item.avatarBgColor ?? AppColors.progressTrack,
                      shape: BoxShape.circle,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: item.avatarImagePath != null
                        ? Image.asset(
                            item.avatarImagePath!,
                            fit: BoxFit.cover,
                          )
                        : Center(
                            child: SvgPicture.asset(
                              item.iconPath!,
                              width: item.iconWidth ?? 20,
                              height: item.iconHeight ?? 20,
                            ),
                          ),
                  ),
                  if (item.showOnlineDot)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  if (item.groupMemberBadge != null)
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            item.groupMemberBadge!,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (item.smallBadgeIconPath != null)
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            item.smallBadgeIconPath!,
                            width: 10,
                            height: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Main thread info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDark,
                                  height: 22 / 16,
                                ),
                              ),
                            ),
                            if (item.showVerifiedIcon) ...[
                              const SizedBox(width: 6),
                              SvgPicture.asset(
                                'assets/icons/ic_msg_verified_small.svg',
                                width: 13.75,
                                height: 13.13,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.time,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight:
                              isUnread ? FontWeight.w600 : FontWeight.w700,
                          color:
                              isUnread ? AppColors.errorRed : AppColors.textBody,
                          letterSpacing: 0.44,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 1),
                        decoration: BoxDecoration(
                          color: item.tagBgColor,
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          item.tagLabel,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: item.tagTextColor,
                            height: 15 / 10,
                          ),
                        ),
                      ),
                      if (item.subtitleMeta.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            item.subtitleMeta,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              color: AppColors.textBody,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.showReadTicks) ...[
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: SvgPicture.asset(
                            'assets/icons/ic_msg_read_ticks.svg',
                            width: 15.51,
                            height: 8.52,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: item.messageSenderPrefix != null
                            ? RichText(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                text: TextSpan(
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textDark,
                                    height: 19 / 13.5,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '${item.messageSenderPrefix!} ',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                    TextSpan(text: item.messagePreview),
                                  ],
                                ),
                              )
                            : Text(
                                item.messagePreview,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13.5,
                                  fontWeight: isUnread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isUnread
                                      ? AppColors.textDark
                                      : AppColors.textBody,
                                  height: 19 / 13.5,
                                ),
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isUnread) ...[
              const SizedBox(width: 8),
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: AppColors.errorRed,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${item.unreadCount}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
