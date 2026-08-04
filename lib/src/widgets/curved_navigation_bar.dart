import 'package:flutter/material.dart';

import '../controllers/navigation_controller.dart';
import '../enums/navigation_animation.dart';
import '../models/navigation_item.dart';
import '../services/navigation_animation_service.dart';
import '../utils/navigation_constants.dart';
import 'navigation_background.dart';
import 'navigation_item_widget.dart';

/// A customizable curved bottom navigation bar.
class CurvedNavigationBar extends StatefulWidget {
  /// Creates a curved navigation bar.
  const CurvedNavigationBar({
    super.key,
    required this.items,
    this.controller,
    this.initialIndex = 0,
    this.height = NavigationConstants.height,
    this.backgroundColor = NavigationConstants.backgroundColor,
    this.shadowColor = NavigationConstants.shadowColor,
    this.elevation = NavigationConstants.elevation,
    this.cornerRadius = NavigationConstants.borderRadius,
    this.curveRadius = 32,
    this.animation = NavigationAnimation.scale,
    this.useSafeArea = true,
    this.onTap,
  });

  /// Navigation items.
  final List<NavigationItem> items;

  /// Navigation controller.
  final NavigationController? controller;

  /// Initially selected index.
  final int initialIndex;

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

  /// Center curve radius.
  final double curveRadius;

  /// Animation style.
  final NavigationAnimation animation;

  /// SafeArea support.
  final bool useSafeArea;

  /// Item tap callback.
  final ValueChanged<int>? onTap;

  @override
  State<CurvedNavigationBar> createState() =>
      _CurvedNavigationBarState();
}

class _CurvedNavigationBarState
    extends State<CurvedNavigationBar>
    with TickerProviderStateMixin {
  late final NavigationController _controller;
  late final NavigationAnimationService _animationService;
  late final AnimationController _posController;
  late Animation<double> _posAnimation;

  @override
  void initState() {
    super.initState();

    _controller = widget.controller ??
        NavigationController(
          initialIndex: widget.initialIndex,
        );

    _animationService = NavigationAnimationService(
      vsync: this,
    );

    _posController = AnimationController(
      vsync: this,
      duration: NavigationConstants.animationDuration,
    );

    final double initialPos = widget.items.isEmpty
        ? 0.5
        : (widget.initialIndex + 0.5) / widget.items.length;
    _posAnimation = AlwaysStoppedAnimation<double>(initialPos);

    _controller.addListener(_handleSelectionChanged);

    _animationService.forward();
  }

  @override
  void dispose() {
    _controller.removeListener(_handleSelectionChanged);

    if (widget.controller == null) {
      _controller.dispose();
    }

    _animationService.dispose();
    _posController.dispose();

    super.dispose();
  }

  void _handleSelectionChanged() {
    final double start = _posAnimation.value;
    final double end = widget.items.isEmpty
        ? 0.5
        : (_controller.currentIndex + 0.5) / widget.items.length;

    _posController.reset();
    _posAnimation = Tween<double>(
      begin: start,
      end: end,
    ).animate(CurvedAnimation(
      parent: _posController,
      curve: NavigationConstants.animationCurve,
    ));

    if (widget.animation == NavigationAnimation.none) {
      _posController.value = 1.0;
    } else {
      _posController.forward();
    }

    _animationService.reset();
    _animationService.forward();

    if (mounted) {
      setState(() {});
    }
  }

  void _onItemTap(int index) {
    _controller.changeIndex(index);
    widget.onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _animationService.controller,
        _posController,
      ]),
      builder: (context, _) {
        return NavigationBackground(
          pos: _posAnimation.value,
          height: widget.height,
          backgroundColor: widget.backgroundColor,
          shadowColor: widget.shadowColor,
          elevation: widget.elevation,
          cornerRadius: widget.cornerRadius,
          curveRadius: widget.curveRadius,
          useSafeArea: widget.useSafeArea,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(
              widget.items.length,
              (index) {
                final bool selected =
                    index == _controller.currentIndex;

                double scale = 1.0;
                double opacity = 1.0;
                double translateY = 0.0;

                if (selected) {
                  switch (widget.animation) {
                    case NavigationAnimation.none:
                      break;

                    case NavigationAnimation.scale:
                      scale =
                          _animationService.scaleAnimation.value;
                      break;

                    case NavigationAnimation.fade:
                      opacity =
                          _animationService.fadeAnimation.value;
                      break;

                    case NavigationAnimation.slide:
                      translateY =
                          _animationService.slideAnimation.value;
                      break;
                  }
                }

                return Expanded(
                  child: Transform.translate(
                    offset: Offset(0, translateY),
                    child: NavigationItemWidget(
                      item: widget.items[index],
                      selected: selected,
                      scale: scale,
                      opacity: opacity,
                      onTap: () => _onItemTap(index),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}