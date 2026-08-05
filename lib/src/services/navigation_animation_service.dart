import 'package:flutter/animation.dart';

import '../utils/navigation_constants.dart';

/// Handles animations for the curved navigation bar.
class NavigationAnimationService {
  /// Creates a navigation animation service.
  NavigationAnimationService({
    required TickerProvider vsync,
    required Duration duration,
    required Curve curve,
  }) {
    controller = AnimationController(
      vsync: vsync,
      duration: duration,
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: curve,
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

    iconScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
    ));

    iconOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
    ));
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

  /// Icon scale animation inside sliding circle.
  late final Animation<double> iconScaleAnimation;

  /// Icon opacity animation inside sliding circle.
  late final Animation<double> iconOpacityAnimation;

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