import 'package:flutter/material.dart';

/// Represents a single item in the curved navigation bar.
@immutable
class NavigationItem {
  /// Creates a navigation item.
  const NavigationItem({
    required this.icon,
    this.activeIcon,
    this.label,
    this.badge,
    this.iconColor = Colors.grey,
    this.activeColor = Colors.blue,
  });

  /// Default icon.
  final IconData icon;

  /// Icon shown when selected.
  final IconData? activeIcon;

  /// Optional label.
  final String? label;

  /// Optional badge widget.
  final Widget? badge;

  /// Color of the unselected icon.
  final Color iconColor;

  /// Color of the selected icon.
  final Color activeColor;

  /// Returns a copy of this item with updated values.
  NavigationItem copyWith({
    IconData? icon,
    IconData? activeIcon,
    String? label,
    Widget? badge,
    Color? iconColor,
    Color? activeColor,
  }) {
    return NavigationItem(
      icon: icon ?? this.icon,
      activeIcon: activeIcon ?? this.activeIcon,
      label: label ?? this.label,
      badge: badge ?? this.badge,
      iconColor: iconColor ?? this.iconColor,
      activeColor: activeColor ?? this.activeColor,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is NavigationItem &&
            runtimeType == other.runtimeType &&
            icon == other.icon &&
            activeIcon == other.activeIcon &&
            label == other.label &&
            badge == other.badge &&
            iconColor == other.iconColor &&
            activeColor == other.activeColor;
  }

  @override
  int get hashCode => Object.hash(
    icon,
    activeIcon,
    label,
    badge,
    iconColor,
    activeColor,
  );
}