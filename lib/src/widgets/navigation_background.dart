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
    this.color = Colors.white,
    this.shadowColor = NavigationConstants.shadowColor,
    this.elevation = NavigationConstants.elevation,
    this.cornerRadius = NavigationConstants.borderRadius,
    this.curveRadius = 32,
    this.circleRadius,
    this.useSafeArea = true,
    this.floatingWidget,
    this.floatingWidgetOffset,
  });

  /// Content displayed on top of the background.
  final Widget child;

  /// Relative horizontal position of the curve center (0.0 to 1.0).
  final double pos;

  /// Navigation bar height.
  final double height;

  /// Background color of the region behind the bar.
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

  /// Radius of the floating circle.
  final double? circleRadius;

  /// Whether to respect the bottom safe area.
  final bool useSafeArea;

  /// Optional sliding floating widget.
  final Widget? floatingWidget;

  /// Vertical offset of the floating widget.
  final double? floatingWidgetOffset;

  @override
  Widget build(BuildContext context) {
    final double bottomInset =
    useSafeArea ? MediaQuery.paddingOf(context).bottom : 0;

    return SizedBox(
      height: height + bottomInset,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth;
          final double centerX = width * pos;
          final double activeCircleRadius = circleRadius ?? curveRadius * 0.7;
          final double topOffset = floatingWidgetOffset ?? -activeCircleRadius * 0.9;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: CurvedNavigationPainter(
                    backgroundColor: backgroundColor,
                    color: color,
                    shadowColor: shadowColor,
                    elevation: elevation,
                    cornerRadius: cornerRadius,
                    curveRadius: curveRadius,
                    pos: pos,
                  ),
                ),
              ),

              if (floatingWidget != null)
                Positioned(
                  left: centerX - activeCircleRadius,
                  top: topOffset,
                  width: activeCircleRadius * 2,
                  height: activeCircleRadius * 2,
                  child: floatingWidget!,
                ),

              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: bottomInset,
                child: child,
              ),
            ],
          );
        },
      ),
    );
  }
}