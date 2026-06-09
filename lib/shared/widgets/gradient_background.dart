import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundTop,
            AppColors.backgroundDark,
            AppColors.backgroundBottom,
          ],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _SubtleGridPainter()),
            ),
          ),
          Positioned(
            top: -120,
            right: -100,
            child: _SoftSpot(
              size: 260,
              color: AppColors.accentGold.withOpacity(0.08),
            ),
          ),
          Positioned(
            bottom: -140,
            left: -120,
            child: _SoftSpot(
              size: 300,
              color: AppColors.secondaryBlue.withOpacity(0.14),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _SoftSpot extends StatelessWidget {
  final double size;
  final Color color;

  const _SoftSpot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 90, spreadRadius: 28)],
      ),
    );
  }
}

class _SubtleGridPainter extends CustomPainter {
  const _SubtleGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.014)
      ..strokeWidth = 1;

    const step = 48.0;

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
