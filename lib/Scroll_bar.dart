/*
import 'dart:ui';

import 'package:flutter/material.dart';
import 'Navigation/navigation_button_list.dart';


class ScrollableHomePage extends StatefulWidget {
  const ScrollableHomePage({super.key});

  @override
  State<ScrollableHomePage> createState() => _ScrollableHomePageState();
}

class _ScrollableHomePageState extends State<ScrollableHomePage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        actions: [
          NavigationButtonList(controller: _pageController),
        ],
      ),
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse, // 👈 enables mouse scroll
          },
        ),
        child: PageView(
          controller: _pageController,
          scrollDirection: Axis.vertical, // 👈 vertical scroll
          children: const [
            Center(child: Text('HOME', style: TextStyle(fontSize: 30))),
            Center(child: Text('ABOUT US', style: TextStyle(fontSize: 30))),
            Center(child: Text('SERVICES', style: TextStyle(fontSize: 30))),
            Center(child: Text('CLIENTS', style: TextStyle(fontSize: 30))),
            Center(child: Text('CONTACT US', style: TextStyle(fontSize: 30))),
          ],
        ),
      ),
    );
  }
}
*/
