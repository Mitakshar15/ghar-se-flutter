import 'package:flutter/material.dart';
import 'package:gharse_mobile/config/tokens.dart';

/// The Ghar Se app-icon glyph: a stylised "house" SVG inside a rounded
/// white square, with a saffron dot inside the doorway. Used on the splash
/// screen. Mirrors the prototype.
class GsAppIcon extends StatelessWidget {
  const GsAppIcon({super.key, this.size = 96, this.sparkle = true});

  final double size;
  final bool sparkle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + (sparkle ? 18 : 0),
      height: size + (sparkle ? 18 : 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // White rounded square with the house glyph
          Positioned(
            left: 0,
            top: sparkle ? 12 : 0,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(size * 0.24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: CustomPaint(painter: _HouseGlyph()),
            ),
          ),
          // Saffron sparkle pinned top-right
          if (sparkle)
            const Positioned(
              right: 0,
              top: 0,
              child: Icon(
                Icons.auto_awesome,
                size: 22,
                color: GsColors.brass,
              ),
            ),
        ],
      ),
    );
  }
}

/// Hand-drawn house glyph — green outline + saffron dot — matches the prototype.
class _HouseGlyph extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final inset = size.width * 0.22;
    final houseRect = Rect.fromLTRB(inset, inset, size.width - inset, size.height - inset * 0.6);

    // House outline (squared archway: vertical sides + horizontal bottom +
    // semicircle top, drawn as one path).
    final path = Path()
      ..moveTo(houseRect.left, houseRect.bottom)
      ..lineTo(houseRect.left, houseRect.top + houseRect.width / 2)
      ..arcToPoint(
        Offset(houseRect.right, houseRect.top + houseRect.width / 2),
        radius: Radius.circular(houseRect.width / 2),
      )
      ..lineTo(houseRect.right, houseRect.bottom)
      ..close();

    final stroke = Paint()
      ..color = GsColors.green
      ..strokeWidth = size.width * 0.07
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, stroke);

    // Saffron dot — the "door" / focal point
    final dotRadius = size.width * 0.08;
    final dotCenter = Offset(size.width / 2, houseRect.center.dy + dotRadius * 0.6);
    final dotPaint = Paint()..color = GsColors.saffron;
    canvas.drawCircle(dotCenter, dotRadius, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// The "Ghar Se." wordmark with saffron full-stop. Pulls font sizing from
/// the surrounding text style or accepts an explicit size.
class GsWordmark extends StatelessWidget {
  const GsWordmark({super.key, this.fontSize = 44, this.color = Colors.white});

  final double fontSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          color: color,
          letterSpacing: -0.02 * fontSize,
          height: 1,
        ),
        children: const [
          TextSpan(text: 'Ghar Se'),
          TextSpan(
            text: '.',
            style: TextStyle(color: GsColors.saffron),
          ),
        ],
      ),
    );
  }
}
