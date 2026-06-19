import 'package:flutter/material.dart';

/// Grid Background
class GridBackground extends StatelessWidget {
  const GridBackground({
    super.key,
    required this.gridColor,
    this.gridStep = 15.0,
  });

  final Color gridColor;
  final double gridStep;

  @override
  Widget build(BuildContext context) {
    final gridColorOpaque = gridColor.withValues(alpha: 1);
    return Center(
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return RadialGradient(
            center: Alignment.center,
            radius: 0.72,
            colors: [
              Colors.black,
              Colors.transparent,
            ],
            stops: const [0.0, 0.8],
          ).createShader(bounds);
        },
        blendMode: BlendMode.dstIn,
        child: CustomPaint(
          size: Size.infinite,
          painter: _GridPainter(
            step: gridStep,
            color: gridColorOpaque.withValues(alpha: 0.03),
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final double step;
  final Color color;

  _GridPainter({
    required this.step,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
