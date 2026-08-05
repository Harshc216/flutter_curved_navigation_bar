import 'package:flutter/material.dart';
import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Curved Bottom Navigation Bar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          surface: const Color(0xFFEEF2F6),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFEEF2F6),
      appBar: AppBar(
        title: const Text(
          'Curved Navigation Bar',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        color: Colors.blueAccent,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                _page.toString(),
                style: const TextStyle(
                  fontSize: 120.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Page change using state does the same as clicking index 1 navigation button
                  final CurvedNavigationBarState? navBarState =
                      _bottomNavigationKey.currentState;
                  navBarState?.setPage(1);
                },
                child: const Text('Go To Page of index 1'),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        backgroundColor: const Color(0xFFEEF2F6),
        buttonBackgroundColor: Colors.white,
        color: Colors.white,
        curveRadius: 42,
        circleRadius: 20,
        curveItemOffset: -20,
        elevation: 10,
        cornerRadius: 24,
        height: 70.0,
        animationDuration: const Duration(milliseconds: 400),
        items: [
          CurvedNavigationBarItem(
            child: const Icon(Icons.home),
            label: 'Home',
            activeColor: Colors.green,
            circleColor: Colors.white,
            circleIconColor: Colors.green,
            iconColor: Colors.grey,
          ),
          CurvedNavigationBarItem(
            child: const Icon(Icons.star),
            label: 'Page 2',
            activeColor: Colors.green,
            circleColor: Colors.white,
            circleIconColor: Colors.green,
            iconColor: Colors.grey,
          ),
          CurvedNavigationBarItem(
            child: const Icon(Icons.person),
            label: 'Page 3',
            activeColor: Colors.green,
            circleColor: Colors.white,
            circleIconColor: Colors.green,
            iconColor: Colors.grey,
          ),
          CurvedNavigationBarItem(
            child: const Icon(Icons.access_time_filled_rounded),
            label: 'Page 4',
            activeColor: Colors.green,
            circleColor: Colors.white,
            circleIconColor: Colors.green,
            iconColor: Colors.grey,
          ),
        ],
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
      ),
    );
  }
}
