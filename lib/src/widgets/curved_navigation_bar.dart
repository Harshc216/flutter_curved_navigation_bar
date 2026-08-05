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
  CurvedNavigationBar({
    super.key,
    required this.items,
    this.index = 0,
    this.controller,
    this.initialIndex = 0,
    this.height = 75.0,
    this.backgroundColor = Colors.blueAccent,
    this.color = Colors.white,
    this.buttonBackgroundColor,
    this.shadowColor = NavigationConstants.shadowColor,
    this.elevation = NavigationConstants.elevation,
    this.cornerRadius = NavigationConstants.borderRadius,
    this.curveRadius = 32,
    this.circleRadius,
    this.animation = NavigationAnimation.scale,
    this.useSafeArea = true,
    this.onTap,
    this.letIndexChange,
    this.animationCurve = Curves.easeOutCubic,
    this.animationDuration = const Duration(milliseconds: 600),
    this.fixedIndex,
    this.hideSelectedLabel = false,
    this.curveItemOffset,
    this.maxWidth,
  })  : assert(items.isNotEmpty),
        assert(0 <= index && index < items.length),
        assert(0 <= height && height <= 75.0),
        assert(maxWidth == null || 0 <= maxWidth);

  /// Navigation items. Can be generic [Widget]s or custom [CurvedNavigationBarItem]s.
  final List<dynamic> items;

  /// Active tab index.
  final int index;

  /// Navigation controller.
  final NavigationController? controller;

  /// Initially selected index.
  final int initialIndex;

  /// Navigation bar height.
  final double height;

  /// Background color of the region behind the navigation bar.
  final Color backgroundColor;

  /// Color of the navigation bar itself.
  final Color color;

  /// Background color of the active button circle.
  final Color? buttonBackgroundColor;

  /// Shadow color.
  final Color shadowColor;

  /// Shadow elevation.
  final double elevation;

  /// Top corner radius.
  final double cornerRadius;

  /// Center curve radius.
  final double curveRadius;

  /// Active circle button radius.
  final double? circleRadius;

  /// Animation style.
  final NavigationAnimation animation;

  /// SafeArea support.
  final bool useSafeArea;

  /// Item tap callback.
  final ValueChanged<int>? onTap;

  /// Restricts page change on button tap.
  final bool Function(int value)? letIndexChange;

  /// Curves interpolating button change animation.
  final Curve animationCurve;

  /// Duration of button change animation.
  final Duration animationDuration;

  /// Fixed index for the curve. If specified, the curve remains at this index
  /// and does not move when other items are selected.
  final int? fixedIndex;

  /// Whether to hide the label of the item that is currently in the curve.
  final bool hideSelectedLabel;

  /// Vertical translation offset for the item in the curve.
  /// If null, defaults to [NavigationConstants.selectedItemOffset] (negative).
  final double? curveItemOffset;

  /// Maximum width of the navigation bar.
  final double? maxWidth;

  @override
  CurvedNavigationBarState createState() =>
      CurvedNavigationBarState();
}

class CurvedNavigationBarState
    extends State<CurvedNavigationBar>
    with TickerProviderStateMixin {
  late final NavigationController _controller;
  late final NavigationAnimationService _animationService;
  late final AnimationController _posController;
  late Animation<double> _posAnimation;

  /// Changes the selected page programmatically.
  void setPage(int index) {
    _onItemTap(index);
  }

  /// Exposes the list of mapped model items.
  List<CurvedNavigationBarItem> get _itemModels {
    return widget.items.map((item) {
      if (item is CurvedNavigationBarItem) {
        return item;
      }
      return CurvedNavigationBarItem(child: item);
    }).toList();
  }

  @override
  void initState() {
    super.initState();

    final int initialIdx = widget.index != 0
        ? widget.index
        : (widget.controller != null
            ? widget.controller!.currentIndex
            : widget.initialIndex);

    _controller = widget.controller ??
        NavigationController(
          initialIndex: initialIdx,
        );

    _animationService = NavigationAnimationService(
      vsync: this,
      duration: widget.animationDuration,
      curve: widget.animationCurve,
    );

    _posController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    final List<CurvedNavigationBarItem> itemsList = _itemModels;
    final double initialPos = widget.fixedIndex != null
        ? (widget.fixedIndex! + 0.5) / itemsList.length
        : (itemsList.isEmpty
            ? 0.5
            : (initialIdx + 0.5) / itemsList.length);
    _posAnimation = AlwaysStoppedAnimation<double>(initialPos);

    _controller.addListener(_handleSelectionChanged);

    _animationService.forward();
  }

  @override
  void didUpdateWidget(CurvedNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != oldWidget.index) {
      _controller.changeIndex(widget.index);
    }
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
    if (widget.fixedIndex != null) {
      _animationService.reset();
      _animationService.forward();
      if (mounted) {
        setState(() {});
      }
      return;
    }

    final List<CurvedNavigationBarItem> itemsList = _itemModels;
    final double start = _posAnimation.value;
    final double end = itemsList.isEmpty
        ? 0.5
        : (_controller.currentIndex + 0.5) / itemsList.length;

    _posController.reset();
    _posAnimation = Tween<double>(
      begin: start,
      end: end,
    ).animate(CurvedAnimation(
      parent: _posController,
      curve: widget.animationCurve,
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
    if (widget.letIndexChange != null && !widget.letIndexChange!(index)) {
      return;
    }
    _controller.changeIndex(index);
    widget.onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final List<CurvedNavigationBarItem> itemsList = _itemModels;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _animationService.controller,
        _posController,
      ]),
      builder: (context, _) {
        final int curveItemIndex = widget.fixedIndex ?? _controller.currentIndex;
        final double posValue = widget.fixedIndex != null
            ? (widget.fixedIndex! + 0.5) / itemsList.length
            : _posAnimation.value;

        final CurvedNavigationBarItem activeItem = itemsList[curveItemIndex];

        final Widget floatingWidget = Container(
          decoration: BoxDecoration(
            color: activeItem.circleColor ?? widget.buttonBackgroundColor ?? widget.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor,
                blurRadius: widget.elevation,
                offset: Offset(0, widget.elevation / 2),
              ),
            ],
          ),
          child: Center(
            child: IconTheme.merge(
              data: IconThemeData(
                color: activeItem.circleIconColor ?? activeItem.activeColor,
                size: NavigationConstants.iconSize,
              ),
              child: widget.fixedIndex != null
                  ? activeItem.child
                  : FadeTransition(
                      opacity: _animationService.iconOpacityAnimation,
                      child: ScaleTransition(
                        scale: _animationService.iconScaleAnimation,
                        child: activeItem.child,
                      ),
                    ),
            ),
          ),
        );

        Widget bar = NavigationBackground(
          pos: posValue,
          height: widget.height,
          backgroundColor: widget.backgroundColor,
          color: widget.color,
          shadowColor: widget.shadowColor,
          elevation: widget.elevation,
          cornerRadius: widget.cornerRadius,
          curveRadius: widget.curveRadius,
          circleRadius: widget.circleRadius,
          useSafeArea: widget.useSafeArea,
          floatingWidget: floatingWidget,
          floatingWidgetOffset: widget.curveItemOffset,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(
              itemsList.length,
              (index) {
                final bool selected =
                    index == _controller.currentIndex;

                // Calculate relative distance between current curve position and this item's position
                final double itemPos = (index + 0.5) / itemsList.length;
                final double distance = (posValue - itemPos).abs() * itemsList.length;
                final double itemOpacity = distance.clamp(0.0, 1.0);
                final double itemScale = 0.8 + 0.2 * itemOpacity;

                return Expanded(
                  child: NavigationItemWidget(
                    item: itemsList[index],
                    selected: selected,
                    scale: itemScale,
                    opacity: itemOpacity,
                    hideLabel: widget.hideSelectedLabel,
                    onTap: () => _onItemTap(index),
                  ),
                );
              },
            ),
          ),
        );

        if (widget.maxWidth != null) {
          bar = Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: widget.maxWidth!),
              child: bar,
            ),
          );
        }

        return bar;
      },
    );
  }
}