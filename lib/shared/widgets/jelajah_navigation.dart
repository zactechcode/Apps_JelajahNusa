import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';

/// Top glassmorphic navigation header shared by Beranda, Tiket Saya, Pesan, and Profil.
class JelajahTopBar extends StatelessWidget {
  final String title;
  final double titleFontSize;
  final String actionIconPath;
  final double actionIconWidth;
  final double actionIconHeight;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  const JelajahTopBar({
    super.key,
    required this.title,
    this.titleFontSize = 20,
    this.actionIconPath = 'assets/icons/ic_nav_bell.svg',
    this.actionIconWidth = 14.67,
    this.actionIconHeight = 18.33,
    this.onNotificationTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background.withValues(alpha: 0.85),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Brand icon + Page title
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Center(
                          child: Transform.flip(
                            flipX: true,
                            child: Image.asset(
                              'assets/images/logo_header.png',
                              width: 36,
                              height: 38,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                          letterSpacing: titleFontSize >= 20 ? -0.5 : -0.45,
                        ),
                      ),
                    ],
                  ),
                  // Notification & Profile actions
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: onNotificationTap,
                        borderRadius: BorderRadius.circular(9999),
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Center(
                            child: SvgPicture.asset(
                              actionIconPath,
                              width: actionIconWidth,
                              height: actionIconHeight,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      InkWell(
                        onTap: onProfileTap,
                        borderRadius: BorderRadius.circular(9999),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryDark,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/ic_header_user.svg',
                              width: 12,
                              height: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Bottom navigation bar shared across main app tabs.
class JelajahBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const JelajahBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background.withValues(alpha: 0.9),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 64,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    _NavItem(
                      label: 'Beranda',
                      iconPath: currentIndex == 0
                          ? 'assets/icons/ic_nav_home_active.svg'
                          : 'assets/icons/ic_nav_home_inactive.svg',
                      iconWidth: 22,
                      iconHeight: 18.33,
                      isActive: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),
                    _NavItem(
                      label: 'Tiket Saya',
                      iconPath: currentIndex == 1
                          ? 'assets/icons/ic_nav_ticket_active.svg'
                          : 'assets/icons/ic_nav_ticket_inactive.svg',
                      iconWidth: 18.33,
                      iconHeight: 14.67,
                      isActive: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),
                    _NavItem(
                      label: 'Pesan',
                      iconPath: currentIndex == 2
                          ? 'assets/icons/ic_nav_chat_active.svg'
                          : 'assets/icons/ic_nav_chat.svg',
                      iconWidth: currentIndex == 2 ? 20 : 18.33,
                      iconHeight: currentIndex == 2 ? 20 : 18.33,
                      isActive: currentIndex == 2,
                      showBadgeDot: currentIndex == 2,
                      onTap: () => onTap(2),
                    ),
                    _NavItem(
                      label: 'Profil',
                      iconPath: currentIndex == 3
                          ? 'assets/icons/ic_nav_profile_active.svg'
                          : 'assets/icons/ic_nav_profile.svg',
                      iconWidth: 14.67,
                      iconHeight: 14.67,
                      isActive: currentIndex == 3,
                      onTap: () => onTap(3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final String iconPath;
  final double iconWidth;
  final double iconHeight;
  final bool isActive;
  final bool showBadgeDot;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.iconPath,
    required this.iconWidth,
    required this.iconHeight,
    required this.isActive,
    this.showBadgeDot = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 22,
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SvgPicture.asset(
                        iconPath,
                        width: iconWidth,
                        height: iconHeight,
                      ),
                      if (showBadgeDot)
                        Positioned(
                          right: -4,
                          top: -2,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppColors.errorRed,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.background,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isActive ? AppColors.primaryDark : AppColors.textBody,
                  letterSpacing: 0.44,
                  height: 14 / 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
