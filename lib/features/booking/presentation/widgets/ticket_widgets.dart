import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

/// Hero Active Boarding Pass Ticket Card matching Figma node `25:2115`.
class ActiveBoardingPassCard extends StatelessWidget {
  final VoidCallback onFullscreenQr;
  final VoidCallback onMeetPointTap;
  final VoidCallback onChatGuideTap;
  final VoidCallback onDownloadPdfTap;

  const ActiveBoardingPassCard({
    super.key,
    required this.onFullscreenQr,
    required this.onMeetPointTap,
    required this.onChatGuideTap,
    required this.onDownloadPdfTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _buildTopEmeraldHeader(),
          _buildTicketBody(),
          _buildPerforatedSeparator(),
          _buildQrAndActions(),
        ],
      ),
    );
  }

  Widget _buildTopEmeraldHeader() {
    return Container(
      width: double.infinity,
      color: AppColors.primaryDark,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Ambient contour glow circle
          Positioned(
            top: -32,
            right: -32,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/icons/ic_ticket_pass.svg',
                                width: 13.33,
                                height: 10.67,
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
                              'JELAJAHNUSA PASS',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.mintBright,
                                letterSpacing: 0.55,
                                height: 14 / 11,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '#JN-883921',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.3,
                                height: 16 / 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Live Pulsing Readiness Pill
                ClipRRect(
                  borderRadius: BorderRadius.circular(9999),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.mintBright.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.mintBright,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Siap Tap-In',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.mintBright,
                              letterSpacing: -0.275,
                              height: 14 / 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketBody() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Text(
              'Paket Bundling: E-Tiket + Guide Jeep',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.ecoBlockText,
                letterSpacing: 0.44,
                height: 14 / 11,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.amberSoftBg,
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/icons/ic_ticket_clock.svg',
                  width: 11.54,
                  height: 10.64,
                ),
                const SizedBox(width: 4),
                Text(
                  'Besok, 03:00 WIB',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.amberDeepText,
                    letterSpacing: 0.44,
                    height: 14 / 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Taman Nasional Bromo Tengger Semeru',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
              height: 22.5 / 18,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Jalur Sunrise Penanjakan 1 & Kawah Bromo',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textBody,
              height: 16 / 12,
            ),
          ),
          const SizedBox(height: 16),
          // 2x2 Grid Metadata
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.bannerBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _TicketMetaCell(
                        iconPath: 'assets/icons/ic_ticket_calendar.svg',
                        iconWidth: 10.5,
                        iconHeight: 11.67,
                        label: 'Tanggal',
                        value: 'Sabtu, 24 Okt 2026',
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _TicketMetaCell(
                        iconPath: 'assets/icons/ic_ticket_users.svg',
                        iconWidth: 12.83,
                        iconHeight: 9.33,
                        label: 'Kuota',
                        value: '2 Peserta (Dewasa)',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _TicketMetaCell(
                        iconPath: 'assets/icons/ic_ticket_pin.svg',
                        iconWidth: 8.17,
                        iconHeight: 11.67,
                        label: 'Titik Kumpul',
                        value: 'Pos Cemoro Lawang',
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _TicketMetaCell(
                        iconPath: 'assets/icons/ic_ticket_guide.svg',
                        iconWidth: 11.67,
                        iconHeight: 11.67,
                        label: 'Guide Lokal',
                        value: 'Mas Rian (HPI #42)',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerforatedSeparator() {
    return SizedBox(
      height: 28,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                const dashWidth = 5.0;
                const dashSpace = 5.0;
                final count =
                    (constraints.maxWidth / (dashWidth + dashSpace)).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    count,
                    (_) => Container(
                      width: dashWidth,
                      height: 2,
                      color: AppColors.perforationDot,
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            left: -14,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: -14,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQrAndActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      child: Column(
        children: [
          // QR Frame with Sensor Corner Brackets
          GestureDetector(
            onTap: onFullscreenQr,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.bannerBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/ic_ticket_qr_matrix.svg',
                          width: 144,
                          height: 144,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'JN-BRM-9921-OK',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            letterSpacing: 1.2,
                            height: 16 / 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                    top: 0,
                    left: 0,
                    child: _QrCornerBracket(top: true, left: true),
                  ),
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: _QrCornerBracket(top: true, left: false),
                  ),
                  const Positioned(
                    bottom: 0,
                    left: 0,
                    child: _QrCornerBracket(top: false, left: true),
                  ),
                  const Positioned(
                    bottom: 0,
                    right: 0,
                    child: _QrCornerBracket(top: false, left: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Tap hint
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/ic_ticket_tap.svg',
                width: 10.11,
                height: 12.25,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Ketuk untuk perbesar QR Code di gerbang masuk',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textBody,
                    letterSpacing: 0.44,
                    height: 14 / 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Primary Action: Fullscreen QR
          InkWell(
            onTap: onFullscreenQr,
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.accentAmber,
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
                    'assets/icons/ic_ticket_qr_btn.svg',
                    width: 15,
                    height: 15,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Tampilkan QR Layar Penuh',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.14,
                        height: 18 / 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Secondary Quick Action Chips
          Row(
            children: [
              Expanded(
                child: _QuickActionChip(
                  iconPath: 'assets/icons/ic_ticket_meetpoint.svg',
                  iconSize: 16.67,
                  label: 'Titik Temu',
                  onTap: onMeetPointTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _QuickActionChip(
                  iconPath: 'assets/icons/ic_ticket_chat.svg',
                  iconSize: 16.67,
                  label: 'Chat Guide',
                  onTap: onChatGuideTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _QuickActionChip(
                  iconPath: 'assets/icons/ic_ticket_download.svg',
                  iconSize: 13.33,
                  label: 'Unduh PDF',
                  onTap: onDownloadPdfTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TicketMetaCell extends StatelessWidget {
  final String iconPath;
  final double iconWidth;
  final double iconHeight;
  final String label;
  final String value;

  const _TicketMetaCell({
    required this.iconPath,
    required this.iconWidth,
    required this.iconHeight,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: iconWidth,
              height: iconHeight,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBody,
                  letterSpacing: 0.44,
                  height: 14 / 11,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
            letterSpacing: 0.24,
            height: 16 / 12,
          ),
        ),
      ],
    );
  }
}

class _QrCornerBracket extends StatelessWidget {
  final bool top;
  final bool left;

  const _QrCornerBracket({required this.top, required this.left});

  @override
  Widget build(BuildContext context) {
    const borderSide = BorderSide(color: AppColors.primaryDark, width: 2);
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        border: Border(
          top: top ? borderSide : BorderSide.none,
          bottom: !top ? borderSide : BorderSide.none,
          left: left ? borderSide : BorderSide.none,
          right: !left ? borderSide : BorderSide.none,
        ),
        borderRadius: BorderRadius.only(
          topLeft: top && left ? const Radius.circular(4) : Radius.zero,
          topRight: top && !left ? const Radius.circular(4) : Radius.zero,
          bottomLeft: !top && left ? const Radius.circular(4) : Radius.zero,
          bottomRight: !top && !left ? const Radius.circular(4) : Radius.zero,
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final String iconPath;
  final double iconSize;
  final String label;
  final VoidCallback onTap;

  const _QuickActionChip({
    required this.iconPath,
    required this.iconSize,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.progressTrack,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 18,
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: iconSize,
                  height: iconSize,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
                letterSpacing: 0.2,
                height: 13.75 / 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Secondary Upcoming Trip Card matching Figma node `25:2253`.
class UpcomingTripCompactCard extends StatelessWidget {
  final VoidCallback onTap;

  const UpcomingTripCompactCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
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
          children: [
            // Thumbnail with "5 Hari" badge
            SizedBox(
              width: 80,
              height: 80,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.progressTrack,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/images/trip_padar.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    left: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.textDark.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '5 Hari',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/ic_ticket_confirmed.svg',
                          width: 10,
                          height: 10,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Terkonfirmasi',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.emeraldDarkText,
                            letterSpacing: 0.44,
                            height: 14 / 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Trip Pulau Padar & Pantai Pink',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                      letterSpacing: 0.14,
                      height: 18 / 14,
                    ),
                  ),
                  Text(
                    'Open Trip Phinisi • 29 Okt 2026',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textBody,
                      height: 16 / 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/ic_ticket_marina.svg',
                        width: 10.5,
                        height: 11.67,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Labuan Bajo Marina Pos 3',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDark,
                            letterSpacing: 0.44,
                            height: 14 / 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.bannerBg,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/ic_ticket_chevron_right.svg',
                  width: 5.55,
                  height: 9,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
