import 'package:flutter/material.dart';

/// Paints the curved navigation bar background.
class CurvedNavigationPainter extends CustomPainter {
  /// Creates a curved navigation painter.
  const CurvedNavigationPainter({
    required this.backgroundColor,
    required this.color,
    required this.shadowColor,
    required this.elevation,
    required this.cornerRadius,
    required this.curveRadius,
    required this.pos,
  });

  /// Background color of the region behind the navigation bar.
  final Color backgroundColor;

  /// Color of the navigation bar itself.
  final Color color;

  /// Shadow color.
  final Color shadowColor;

  /// Shadow elevation.
  final double elevation;

  /// Top corner radius.
  final double cornerRadius;

  /// Radius of the center curve.
  final double curveRadius;

  /// Relative horizontal position of the curve center (0.0 to 1.0).
  final double pos;

  @override
  void paint(Canvas canvas, Size size) {
    if (backgroundColor != Colors.transparent) {
      final bgPaint = Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.fill;
      canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);
    }

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final shadowPath = _buildPath(size);

    canvas.drawShadow(
      shadowPath,
      shadowColor,
      elevation,
      true,
    );

    canvas.drawPath(
      shadowPath,
      paint,
    );
  }

  Path _buildPath(Size size) {
    final path = Path();

    final centerX = size.width * pos;
    final double dipWidth = curveRadius * 1.2;
    final double dipHeight = curveRadius * 0.9;

    path.moveTo(0, cornerRadius);

    // Top Left Corner
    path.quadraticBezierTo(
      0,
      0,
      cornerRadius,
      0,
    );

    // Before Center Curve
    path.lineTo(centerX - dipWidth, 0);

    // Down Curve (S-curve to bottom of dip)
    path.cubicTo(
      centerX - dipWidth / 2,
      0,
      centerX - dipWidth / 2,
      dipHeight,
      centerX,
      dipHeight,
    );

    // Up Curve (S-curve back to top edge)
    path.cubicTo(
      centerX + dipWidth / 2,
      dipHeight,
      centerX + dipWidth / 2,
      0,
      centerX + dipWidth,
      0,
    );

    // Top Right
    path.lineTo(size.width - cornerRadius, 0);

    // Right Corner
    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      cornerRadius,
    );

    // Bottom
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldRepaint(
    covariant CurvedNavigationPainter oldDelegate,
  ) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.color != color ||
        oldDelegate.shadowColor != shadowColor ||
        oldDelegate.elevation != elevation ||
        oldDelegate.cornerRadius != cornerRadius ||
        oldDelegate.curveRadius != curveRadius ||
        oldDelegate.pos != pos;
  }
}