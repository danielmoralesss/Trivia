import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/glass_card.dart';

class GameModeChip extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool selected;
  final Color glowColor;
  final VoidCallback onTap;

  const GameModeChip({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.glowColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      selected: selected,
      glowColor: glowColor,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: glowColor.withOpacity(selected ? 0.22 : 0.12),
              border: Border.all(color: glowColor.withOpacity(0.44)),
            ),
            child: Icon(icon, color: AppColors.white, size: 22),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.white,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteSoft,
                  height: 1.25,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
