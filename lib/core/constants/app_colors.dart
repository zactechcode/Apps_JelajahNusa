import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF00A896);
  static const Color primaryDark = Color(0xFF006B5F);
  static const Color primaryDeep = Color(0xFF306855);
  static const Color primaryLight = Color(0xFFB4EFD6);
  static const Color primaryLightBg = Color(0x4DB4EFD6); // 30% opacity
  static const Color primaryLightBg40 = Color(0x66B4EFD6); // 40% opacity
  static const Color primaryGradientEnd = Color(0xFF007E70);
  static const Color accentAmber = Color(0xFFD08446);
  static const Color mintBright = Color(0xFF79F7E3);

  // Status & Badge Colors
  static const Color amberSoftBg = Color(0xFFFFDCC4);
  static const Color amberDeepText = Color(0xFF6F3800);
  static const Color amberRatingText = Color(0xFF8E4E14);
  static const Color redSoftBg = Color(0xFFFFDAD6);
  static const Color redDeepText = Color(0xFF93000A);
  static const Color emeraldDarkText = Color(0xFF15503E);
  static const Color chipMutedBg = Color(0xFFE2E7FF);
  static const Color blueGrayMuted = Color(0xFFD2D9F4);
  static const Color navyScrim = Color(0xFF283044);
  static const Color perforationDot = Color(0xFFBBCAC5);

  // Background
  static const Color background = Color(0xFFFAF8FF);
  static const Color surface = Colors.white;
  static const Color bannerBg = Color(0xFFF2F3FF);
  static const Color progressInactive = Color(0xFFDAE2FD);
  static const Color progressTrack = Color(0xFFEAEDFF);

  // Form & Inputs
  static const Color inputBg = Color(0xFFF8FAFC);
  static const Color inputBorder = Color(0xFFDAE2FD);
  static const Color socialBorder = Color(0xFFE0E8F0);
  static const Color guestBtnBg = Color(0xFFE6F7F2);

  // Text
  static const Color textDark = Color(0xFF131B2E);
  static const Color textBody = Color(0xFF3C4946);
  static const Color textMuted = Color(0xFF6C7A76);
  static const Color textLight = Color(0xFFEEF0FF);

  // Eco Block
  static const Color ecoBlockText = Color(0xFF376E5B);

  // Extended Group Feature Colors (Booking, Titik Kumpul, Chat, E-Tiket PDF, Splash)
  static const Color teal = Color(0xFF0B7A67);
  static const Color tealDark = Color(0xFF0A5C4F);
  static const Color tealLight = Color(0xFFE3F3EF);
  static const Color orange = Color(0xFFD9793B);
  static const Color orangeLight = Color(0xFFFFF4E6);
  static const Color pageBgMuted = Color(0xFFF4F6F5);
  static const Color bookingPrimary = Color(0xFF00967B);
  static const Color bookingBg = Color(0xFFF6F8F7);
  static const Color bookingMintSurface = Color(0xFFE5F4F0);
  static const Color bookingMintBorder = Color(0xFFB5E2D6);
  static const Color bookingCardBorder = Color(0xFFE3E8E6);
  static const Color errorRed = Color(0xFFBA1A1A);
  static const Color mintDeepText = Color(0xFF005047);
}

class AppTextStyles {
  static TextStyle get stepLabel => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryDeep,
        letterSpacing: 0.6,
      );

  static TextStyle get stepIndicator => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.textBody,
        letterSpacing: 0.44,
      );

  static TextStyle get brandTitle => GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: AppColors.textDark,
        letterSpacing: -0.5,
      );

  static TextStyle get brandSubtitle => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textBody,
      );

  static TextStyle get sectionTitle => GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
        letterSpacing: -0.6,
      );

  static TextStyle get sectionSubtitle => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textBody,
      );

  static TextStyle get sectionHeading3 => GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      );

  static TextStyle get cardTitle => GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textLight,
      );

  static TextStyle get cardSubtitle => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryLight,
        letterSpacing: 0.275,
      );

  static TextStyle get badgeLabel => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryDark,
        letterSpacing: 0.44,
      );

  static TextStyle get selectedCountBadge => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryDark,
        letterSpacing: 0.44,
      );

  static TextStyle get pillSelected => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.24,
      );

  static TextStyle get pillUnselected => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
        letterSpacing: 0.24,
      );

  static TextStyle get ecoText => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.ecoBlockText,
      );

  static TextStyle get ctaButton => GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      );

  static TextStyle get ctaHelper => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.textBody,
        letterSpacing: 0.44,
      );

  static TextStyle get searchHint => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textMuted,
      );

  static TextStyle get minLabel => GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: AppColors.textBody,
        letterSpacing: 0.44,
      );
}
