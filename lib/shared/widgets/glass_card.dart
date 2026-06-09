import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_durations.dart';
import '../../core/constants/app_radius.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool selected;
  final Color? glowColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.selected = false,
    this.glowColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveAccent = glowColor ?? AppColors.accentGold;
    final borderColor = selected
        ? effectiveAccent.withOpacity(0.80)
        : AppColors.border.withOpacity(0.90);

    return AnimatedContainer(
      duration: AppDurations.normal,
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        color: selected
            ? AppColors.surfaceStrong.withOpacity(0.96)
            : AppColors.surface.withOpacity(0.86),
        border: Border.all(color: borderColor, width: selected ? 1.4 : 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(selected ? 0.24 : 0.18),
            blurRadius: selected ? 20 : 14,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashColor: effectiveAccent.withOpacity(0.06),
            highlightColor: effectiveAccent.withOpacity(0.04),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
