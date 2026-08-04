import 'package:flutter/material.dart';

import '../models/navigation_item.dart';
import '../utils/navigation_constants.dart';

/// Displays a single navigation item.
class NavigationItemWidget extends StatelessWidget {
  /// Creates a navigation item widget.
  const NavigationItemWidget({
    super.key,
    required this.item,
    required this.selected,
    this.scale = 1.0,
    this.opacity = 1.0,
    this.onTap,
  });

  /// Navigation item.
  final NavigationItem item;

  /// Whether this item is selected.
  final bool selected;

  /// Scale animation value.
  final double scale;

  /// Fade animation value.
  final double opacity;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = selected
        ? item.activeColor
        : item.iconColor;

    final IconData icon = selected
        ? (item.activeIcon ?? item.icon)
        : item.icon;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: SizedBox(
        width: double.infinity,
        height: NavigationConstants.height,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            AnimatedOpacity(
              opacity: opacity,
              duration: NavigationConstants.animationDuration,
              child: AnimatedScale(
                scale: scale,
                duration: NavigationConstants.animationDuration,
                curve: NavigationConstants.animationCurve,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? item.activeColor.withValues(alpha: 0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        icon,
                        color: iconColor,
                        size: NavigationConstants.iconSize,
                      ),
                    ),
                    if (item.label != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.label!,
                        style: TextStyle(
                          fontSize:
                          NavigationConstants.labelSize,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? item.activeColor
                              : item.iconColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            if (item.badge != null)
              Positioned(
                top: 10,
                right: 22,
                child: item.badge!,
              ),
          ],
        ),
      ),
    );
  }
}