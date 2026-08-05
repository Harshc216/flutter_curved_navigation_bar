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
    this.hideLabel = false,
    this.onTap,
  });

  /// Navigation item.
  final CurvedNavigationBarItem item;

  /// Whether this item is selected.
  final bool selected;

  /// Scale animation value.
  final double scale;

  /// Fade animation value.
  final double opacity;

  /// Whether to hide the label.
  final bool hideLabel;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = selected
        ? (item.activeIconColor ?? item.activeColor)
        : item.iconColor;

    final Widget iconWidget = IconTheme.merge(
      data: IconThemeData(
        color: iconColor,
        size: NavigationConstants.iconSize,
      ),
      child: item.child,
    );

    final TextStyle defaultTextStyle = TextStyle(
      fontSize: NavigationConstants.labelSize,
      fontWeight: FontWeight.w600,
      color: selected ? item.activeColor : item.iconColor,
    );

    final TextStyle textStyle = item.labelStyle != null
        ? defaultTextStyle.merge(item.labelStyle)
        : defaultTextStyle;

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
            Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    iconWidget,
                    if (item.label != null && (!hideLabel || opacity > 0.5)) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.label!,
                        style: textStyle,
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
                child: Opacity(
                  opacity: opacity,
                  child: item.badge!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}