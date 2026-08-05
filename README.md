# flutter_curved_navigation_bar

[![Flutter Version](https://img.shields.io/badge/Flutter-%3E%3D1.17.0-blue.svg)](https://flutter.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange.svg)](#)

**flutter_curved_navigation_bar** is a premium, highly customizable, and interactive curved navigation bar widget for Flutter. It features smooth Bezier S-curve notch animations, flexible custom styling (with adjustable circle/notch ratios), standalone/controller-based state tracking, requirement badges, and text labels.

---

## 📷 Preview

<p align="center">
  <img src="assets/curved_navigation_bar.png" alt="Curved Navigation Bar Preview" width="450"/>
</p>

*A premium bottom navigation bar featuring dynamic S-curve notch transitions, rounded top edges, standalone text labels, and independent circle floating offsets.*

---

## ✨ Features

- **📊 Real-time S-Curve Morphing**
  - Smooth Bezier S-curve notch transitions that morph and slide dynamically as tabs change.
- **📏 Independent Circle & Notch Sizing**
  - Customize the active circle size (`circleRadius`) and background cutout notch (`curveRadius`) independently. This allows you to float the active button high, showing the curved notch dipping down underneath it.
- **📝 Flexible Item Options**
  - Accepts generic widgets (like `Icon`, `Text`) or custom `CurvedNavigationBarItem` models displaying badges, active/inactive coloring, and text labels.
- **🚀 Standalone & Controller Support**
  - Works completely standalone out-of-the-box using the `index` property.
  - Can be synchronized across views using the dedicated `NavigationController`, or controlled programmatically via `GlobalKey<CurvedNavigationBarState>`.
- **🎨 Premium Custom Styling**
  - Control bar `height`, `backgroundColor`, `color` (bar background), `buttonBackgroundColor` (active circle), `elevation`, `cornerRadius` (rounded bar edges), and `maxWidth`.

---

## 📦 Installation

To use this library in your Flutter project, add it to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  flutter:
    sdk: flutter
  # From local or pub.dev
  flutter_curved_navigation_bar: ^0.0.1
```

Or reference it directly from a Git repository:

```yaml
dependencies:
  flutter_curved_navigation_bar:
    git:
      url: https://github.com/your_username/flutter_curved_navigation_bar.git
      ref: main
```

---

## 🚀 Usage

Import the package in your Dart code:

```dart
import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';
```

### 1. Simple Standalone Curved Navigation Bar (Generic Widgets)
By default, the navigation bar works completely standalone using standard widgets as items.

```dart
CurvedNavigationBar(
  backgroundColor: Colors.blueAccent,
  items: const <Widget>[
    Icon(Icons.add, size: 30),
    Icon(Icons.list, size: 30),
    Icon(Icons.compare_arrows, size: 30),
  ],
  onTap: (index) {
    // Handle button tap
  },
)
```

### 2. Labeled Navigation Bar with Custom Sizing (Matching Preview)
You can configure a smaller active circle button (`circleRadius: 20`) sitting inside a wider curve cutout (`curveRadius: 42`) to leave a spacious gap showing the bottom curve notch dipping underneath the circle.

```dart
CurvedNavigationBar(
  backgroundColor: const Color(0xFFEEF2F6),
  buttonBackgroundColor: Colors.white,
  color: Colors.white,
  curveRadius: 42,
  circleRadius: 20,
  curveItemOffset: -20,
  cornerRadius: 24,
  height: 70.0,
  items: const [
    CurvedNavigationBarItem(
      child: Icon(Icons.home),
      label: 'Home',
      activeColor: Colors.green,
      circleColor: Colors.white,
      circleIconColor: Colors.green,
      iconColor: Colors.grey,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.star),
      label: 'Page 2',
      activeColor: Colors.green,
      circleColor: Colors.white,
      circleIconColor: Colors.green,
      iconColor: Colors.grey,
    ),
  ],
  onTap: (index) {
    // Handle tap
  },
)
```

### 3. Dynamic Synchronization with `NavigationController`
You can link the active index directly with a `NavigationController` to manage tab states dynamically across multiple screens or widgets.

```dart
final NavigationController _navController = NavigationController(initialIndex: 0);

// Use controller inside widget
CurvedNavigationBar(
  controller: _navController,
  items: myItemsList,
  onTap: (index) {
    // Action when tab changed
  },
)

// Trigger page change elsewhere in your code:
_navController.changeIndex(2);
_navController.next(myItemsList.length);
```

### 4. Programmatic Page Control (State Method)
You can assign a `GlobalKey<CurvedNavigationBarState>` to programmatically navigate to different tabs using the `setPage(index)` method.

```dart
// 1. Define the GlobalKey
final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

// 2. Assign key to the widget
CurvedNavigationBar(
  key: _bottomNavigationKey,
  items: myItemsList,
  onTap: (index) {
    // Handle tap
  },
)

// 3. Trigger page change programmatically
ElevatedButton(
  child: const Text('Go To Page 1'),
  onPressed: () {
    final CurvedNavigationBarState? navBarState = _bottomNavigationKey.currentState;
    navBarState?.setPage(1);
  },
)
```

---

## 🛠️ API Reference

### `CurvedNavigationBar` properties:

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `items` | `List<dynamic>` | *Required* | Navigation items. Can be standard `Widget`s or custom `CurvedNavigationBarItem`s. |
| `index` | `int` | `0` | Active tab index. |
| `controller` | `NavigationController?` | `null` | Synchronized navigation controller. |
| `initialIndex` | `int` | `0` | Initially selected index. |
| `height` | `double` | `75.0` | Sizing height of the navigation bar (min 0.0, max 75.0). |
| `backgroundColor` | `Color` | `Colors.blueAccent` | Background color of the region behind the navigation bar. |
| `color` | `Color` | `Colors.white` | Background color of the navigation bar itself. |
| `buttonBackgroundColor` | `Color?` | `null` | Background color of the active button circle (falls back to `color` if null). |
| `shadowColor` | `Color` | `Colors.black26` | Elevation shadow color. |
| `elevation` | `double` | `8.0` | Depth elevation of the shadow. |
| `cornerRadius` | `double` | `24.0` | Rounded corner radius of the top bar edge. |
| `curveRadius` | `double` | `32.0` | Background notch curve radius. |
| `circleRadius` | `double?` | `null` | Active circle button radius (defaults to `curveRadius * 0.7`). |
| `animation` | `NavigationAnimation` | `NavigationAnimation.scale` | Animation style for transition (`scale`, `slide`, `fade`, `none`). |
| `useSafeArea` | `bool` | `true` | Apply safe padding insets for bottom device safe area. |
| `onTap` | `ValueChanged<int>?` | `null` | Tab tap callback. |
| `letIndexChange` | `bool Function(int)?` | `null` | Callback to restrict/allow specific index switches. |
| `animationCurve` | `Curve` | `Curves.easeOutCubic` | Transition easing curve. |
| `animationDuration` | `Duration` | `600ms` | Transition animation duration. |
| `fixedIndex` | `int?` | `null` | If specified, locks the active notch curve static at this index. |
| `hideSelectedLabel` | `bool` | `false` | Hide label text under the active dynamic circle. |
| `curveItemOffset` | `double?` | `null` | Floating vertical offset for the active circle container. |
| `maxWidth` | `double?` | `null` | Maximum width constraint of the navigation bar. |

### `CurvedNavigationBarItem` properties:

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `child` | `Widget?` | `null` | Main icon widget. |
| `icon` | `IconData?` | `null` | Legacy icon support. Automatically wraps in `Icon(icon)` if child is null. |
| `label` | `String?` | `null` | Text label displayed under the unselected icon. |
| `labelStyle` | `TextStyle?` | `null` | Sizing/custom styling of the item label. |
| `badge` | `Widget?` | `null` | Suffix requirement badge widget. |
| `iconColor` | `Color` | `Colors.grey` | Unselected icon color. |
| `activeColor` | `Color` | `Colors.blue` | Selected icon color. |
| `circleColor` | `Color?` | `null` | Container background color override when active. |
| `circleIconColor` | `Color?` | `null` | Icon color when sitting inside active circle container. |
| `activeIconColor` | `Color?` | `null` | Icon color when active but static. |

---

## 📄 License

```lic
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
