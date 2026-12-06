import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/app_colors.dart';

/// Destination card data model
class DestinationData {
  final String title;
  final String category;
  final String guideInfo;
  final String imagePath;
  final String iconPath;

  const DestinationData({
    required this.title,
    required this.category,
    required this.guideInfo,
    required this.imagePath,
    required this.iconPath,
  });
}

/// Destination card widget (2-column grid item)
class DestinationCard extends StatelessWidget {
  final DestinationData data;
  final bool isSelected;
  final VoidCallback onTap;

  const DestinationCard({
    super.key,
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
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
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.asset(
                  data.imagePath,
                  fit: BoxFit.cover,
                ),
                // Gradient scrim
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.1),
                        const Color(0xFF283044).withValues(alpha: 0.3),
                        const Color(0xFF283044).withValues(alpha: 0.9),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
                // Top badges
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Category badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(9999),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Text(
                          data.category,
                          style: AppTextStyles.badgeLabel,
                        ),
                      ),
                      // Check / uncheck icon
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.white.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color:
                                        Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            isSelected
                                ? 'assets/icons/ic_check.svg'
                                : 'assets/icons/ic_uncheck.svg',
                            width: 11,
                            height: 8,
                            colorFilter: isSelected
                                ? const ColorFilter.mode(
                                    Colors.white, BlendMode.srcIn)
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Bottom content
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        style: AppTextStyles.cardTitle,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          SvgPicture.asset(
                            data.iconPath,
                            width: 12,
                            height: 13,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primaryLight,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            data.guideInfo,
                            style: AppTextStyles.cardSubtitle,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Adventure preference pill data
class PreferencePillData {
  final String label;
  final String iconPath;

  const PreferencePillData({
    required this.label,
    required this.iconPath,
  });
}

/// Multi-select pill widget
class PreferencePill extends StatelessWidget {
  final PreferencePillData data;
  final bool isSelected;
  final VoidCallback onTap;

  const PreferencePill({
    super.key,
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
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
              data.iconPath,
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.white : AppColors.textDark,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              data.label,
              style: isSelected
                  ? AppTextStyles.pillSelected
                  : AppTextStyles.pillUnselected,
            ),
          ],
        ),
      ),
    );
  }
}
