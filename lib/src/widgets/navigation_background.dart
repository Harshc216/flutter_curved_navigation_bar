import 'package:flutter/material.dart';

import '../painters/curved_navigation_painter.dart';
import '../utils/navigation_constants.dart';

/// Background for the curved navigation bar.
class NavigationBackground extends StatelessWidget {
  /// Creates a navigation background.
  const NavigationBackground({
    super.key,
    required this.child,
    required this.pos,
    this.height = NavigationConstants.height,
    this.backgroundColor = NavigationConstants.backgroundColor,
    this.shadowColor = NavigationConstants.shadowColor,
    this.elevation = NavigationConstants.elevation,
    this.cornerRadius = NavigationConstants.borderRadius,
    this.curveRadius = 32,
    this.useSafeArea = true,
  });

  /// Content displayed on top of the background.
  final Widget child;

  /// Relative horizontal position of the curve center (0.0 to 1.0).
  final double pos;

  /// Navigation bar height.
  final double height;

  /// Background color.
  final Color backgroundColor;

  /// Shadow color.
  final Color shadowColor;

  /// Shadow elevation.
  final double elevation;

  /// Top corner radius.
  final double cornerRadius;

  /// Radius of the center curve.
  final double curveRadius;

  /// Whether to respect the bottom safe area.
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final double bottomInset =
    useSafeArea ? MediaQuery.paddingOf(context).bottom : 0;

    return SizedBox(
      height: height + bottomInset,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: CurvedNavigationPainter(
                backgroundColor: backgroundColor,
                shadowColor: shadowColor,
                elevation: elevation,
                cornerRadius: cornerRadius,
                curveRadius: curveRadius,
                pos: pos,
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: bottomInset,
            child: child,
          ),
        ],
      ),
    );
  }
}