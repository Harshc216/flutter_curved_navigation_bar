import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';

void main() {
  group('NavigationController', () {
    test('initial index', () {
      final controller = NavigationController();

      expect(controller.currentIndex, 0);
    });

    test('change index', () {
      final controller = NavigationController();

      controller.changeIndex(2);

      expect(controller.currentIndex, 2);
    });

    test('jump to index', () {
      final controller = NavigationController();

      controller.jumpTo(3);

      expect(controller.currentIndex, 3);
    });

    test('next item', () {
      final controller = NavigationController();

      controller.next(5);

      expect(controller.currentIndex, 1);
    });

    test('previous item', () {
      final controller = NavigationController(
        initialIndex: 2,
      );

      controller.previous();

      expect(controller.currentIndex, 1);
    });

    test('reset controller', () {
      final controller = NavigationController(
        initialIndex: 3,
      );

      controller.reset();

      expect(controller.currentIndex, 0);
    });
  });

  group('NavigationItem', () {
    test('copyWith updates values', () {
      final item = NavigationItem(
        icon: Icons.home,
        label: 'Home',
      );

      final updated = item.copyWith(
        label: 'Dashboard',
      );

      expect(updated.label, 'Dashboard');
      expect(updated.icon, Icons.home);
    });
  });
}