import 'package:flutter/animation.dart';

import '../utils/navigation_constants.dart';

/// Handles animations for the curved navigation bar.
class NavigationAnimationService {
  /// Creates a navigation animation service.
  NavigationAnimationService({
    required TickerProvider vsync,
  }) {
    controller = AnimationController(
      vsync: vsync,
      duration: NavigationConstants.animationDuration,
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: NavigationConstants.animationCurve,
    );

    scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(animation);

    slideAnimation = Tween<double>(
      begin: 0.0,
      end: -NavigationConstants.selectedItemOffset,
    ).animate(animation);

    fadeAnimation = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(animation);
  }

  /// Main animation controller.
  late final AnimationController controller;

  /// Curved animation.
  late final Animation<double> animation;

  /// Scale animation.
  late final Animation<double> scaleAnimation;

  /// Vertical slide animation.
  late final Animation<double> slideAnimation;

  /// Fade animation.
  late final Animation<double> fadeAnimation;

  /// Plays the forward animation.
  Future<void> forward() {
    return controller.forward();
  }

  /// Plays the reverse animation.
  Future<void> reverse() {
    return controller.reverse();
  }

  /// Resets the animation.
  void reset() {
    controller.reset();
  }

  /// Disposes animation resources.
  void dispose() {
    controller.dispose();
  }
}