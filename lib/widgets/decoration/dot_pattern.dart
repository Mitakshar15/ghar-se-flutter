import 'package:flutter/material.dart';

/// DotPattern — paints a sparse grid of small circles over a coloured
/// background. Mirrors the `.dot-pattern-light` look in the web prototype
/// (white dots over green-dark, ~22px grid, low opacity).
///
/// Use as a backdrop layer:
///   Stack(
///     children: [
///       const Positioned.fill(child: DotPattern()),
///       ... your content ...
///     ],
///   )
class DotPattern extends StatelessWidget {
  const DotPattern({
    super.key,
    this.dotColor = const Color(0xFFFFFFFF),
    this.opacity = 0.15,
    this.spacing = 22,
    this.dotRadius = 1.0,
  });

  final Color dotColor;
  final double opacity;
  final double spacing;
  final double dotRadius;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        size: Size.infinite,
        painter: _DotPainter(
          color: dotColor.withValues(alpha: opacity),
          spacing: spacing,
          radius: dotRadius,
        ),
      ),
    );
  }
}

class _DotPainter extends CustomPainter {
  _DotPainter({required this.color, required this.spacing, required this.radius});

  final Color color;
  final double spacing;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var y = spacing / 2; y < size.height; y += spacing) {
      for (var x = spacing / 2; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotPainter old) =>
      old.color != color || old.spacing != spacing || old.radius != radius;
}
