import 'package:flutter/material.dart';

/// Represents a single labeled item in the curved navigation bar.
@immutable
class CurvedNavigationBarItem {
  /// Creates a navigation item.
  CurvedNavigationBarItem({
    Widget? child,
    this.icon,
    this.label,
    this.labelStyle,
    this.badge,
    this.iconColor = Colors.grey,
    this.activeColor = Colors.blue,
    this.circleColor,
    this.circleIconColor,
    this.activeIconColor,
  }) : child = child ?? (icon != null ? Icon(icon) : const SizedBox.shrink());

  /// The widget to display as the icon (typically an [Icon]).
  final Widget child;

  /// Optional icon data for backward compatibility.
  final IconData? icon;

  /// Optional label text displayed below the child.
  final String? label;

  /// Optional style for the label text.
  final TextStyle? labelStyle;

  /// Optional badge widget.
  final Widget? badge;

  /// Color of the unselected child/icon.
  final Color iconColor;

  /// Color of the selected child/icon.
  final Color activeColor;

  /// Optional background color of the circle container when the item is in the curve.
  final Color? circleColor;

  /// Optional color of the child/icon when the item is in the curve.
  final Color? circleIconColor;

  /// Optional color of the child/icon when the item is selected but not in the curve.
  final Color? activeIconColor;

  /// Returns a copy of this item with updated values.
  CurvedNavigationBarItem copyWith({
    Widget? child,
    IconData? icon,
    String? label,
    TextStyle? labelStyle,
    Widget? badge,
    Color? iconColor,
    Color? activeColor,
    Color? circleColor,
    Color? circleIconColor,
    Color? activeIconColor,
  }) {
    return CurvedNavigationBarItem(
      child: child ?? this.child,
      icon: icon ?? this.icon,
      label: label ?? this.label,
      labelStyle: labelStyle ?? this.labelStyle,
      badge: badge ?? this.badge,
      iconColor: iconColor ?? this.iconColor,
      activeColor: activeColor ?? this.activeColor,
      circleColor: circleColor ?? this.circleColor,
      circleIconColor: circleIconColor ?? this.circleIconColor,
      activeIconColor: activeIconColor ?? this.activeIconColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CurvedNavigationBarItem) return false;
    if (runtimeType != other.runtimeType) return false;

    final bool childrenEqual = (icon != null && other.icon != null)
        ? icon == other.icon
        : child == other.child;

    return childrenEqual &&
        icon == other.icon &&
        label == other.label &&
        labelStyle == other.labelStyle &&
        badge == other.badge &&
        iconColor == other.iconColor &&
        activeColor == other.activeColor &&
        circleColor == other.circleColor &&
        circleIconColor == other.circleIconColor &&
        activeIconColor == other.activeIconColor;
  }

  @override
  int get hashCode => Object.hash(
    child,
    icon,
    label,
    labelStyle,
    badge,
    iconColor,
    activeColor,
    circleColor,
    circleIconColor,
    activeIconColor,
  );
}

/// Backward compatibility alias for [CurvedNavigationBarItem].
typedef NavigationItem = CurvedNavigationBarItem;