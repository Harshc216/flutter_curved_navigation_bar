/// Defines the animation style for the selected navigation item.
enum NavigationAnimation {
  /// No animation.
  none,

  /// Scale animation.
  scale,

  /// Slide animation.
  slide,

  /// Fade animation.
  fade,
}

/// Helper extension for animation types.
extension NavigationAnimationExtension on NavigationAnimation {
  /// Returns true if scale animation is selected.
  bool get isScale => this == NavigationAnimation.scale;

  /// Returns true if slide animation is selected.
  bool get isSlide => this == NavigationAnimation.slide;

  /// Returns true if fade animation is selected.
  bool get isFade => this == NavigationAnimation.fade;

  /// Returns true if no animation is selected.
  bool get isNone => this == NavigationAnimation.none;
}