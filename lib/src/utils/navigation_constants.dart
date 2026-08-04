import 'package:flutter/material.dart';

/// Default values used by the curved navigation bar.
abstract final class NavigationConstants {
  /// Prevent instantiation.
  NavigationConstants._();

  /// Default navigation bar height.
  static const double height = 68.0;

  /// Default icon size.
  static const double iconSize = 26.0;

  /// Default label font size.
  static const double labelSize = 12.0;

  /// Default top corner radius.
  static const double borderRadius = 24.0;

  /// Default selected item lift.
  static const double selectedItemOffset = 12.0;

  /// Default animation duration.
  static const Duration animationDuration =
  Duration(milliseconds: 300);

  /// Default animation curve.
  static const Curve animationCurve = Curves.easeInOut;

  /// Default elevation.
  static const double elevation = 8.0;

  /// Default horizontal padding.
  static const EdgeInsets padding =
  EdgeInsets.symmetric(horizontal: 16);

  /// Default background color.
  static const Color backgroundColor = Colors.white;

  /// Default shadow color.
  static const Color shadowColor = Colors.black26;

  /// Default icon color.
  static const Color iconColor = Colors.grey;

  /// Default selected icon color.
  static const Color activeIconColor = Colors.blue;

  /// Default label color.
  static const Color labelColor = Colors.black87;

  /// Default selected label color.
  static const Color activeLabelColor = Colors.blue;
}