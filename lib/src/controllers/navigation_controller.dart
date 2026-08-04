import 'package:flutter/foundation.dart';

/// Controls the selected index of the curved navigation bar.
class NavigationController extends ChangeNotifier {
  /// Creates a navigation controller.
  NavigationController({
    int initialIndex = 0,
  }) : _currentIndex = initialIndex;

  int _currentIndex;

  /// Currently selected index.
  int get currentIndex => _currentIndex;

  /// Changes the selected index.
  void changeIndex(int index) {
    if (_currentIndex == index) return;

    _currentIndex = index;
    notifyListeners();
  }

  /// Alias for changeIndex().
  void jumpTo(int index) {
    changeIndex(index);
  }

  /// Selects the next item.
  void next(int itemCount) {
    if (itemCount <= 0) return;

    if (_currentIndex < itemCount - 1) {
      changeIndex(_currentIndex + 1);
    }
  }

  /// Selects the previous item.
  void previous() {
    if (_currentIndex > 0) {
      changeIndex(_currentIndex - 1);
    }
  }

  /// Resets the selected index.
  void reset() {
    changeIndex(0);
  }
}