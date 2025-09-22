import 'dart:ui';

import 'package:flutter/material.dart';
import '../Contact/contact_home.dart';
import '../Controller/controller.dart';
import '../Page Home/intro_body.dart';
import '../Service/services_page.dart';
import '../about/about.dart';
import '../navigation/navigation_button_list.dart';

class PageHome extends StatelessWidget {
  final PageController _controller = PageController();

  PageHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background image.png',
              fit: BoxFit.cover,
            ),
          ),

          // Dark overlay for contrast
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),

          // Main content
          Column(
            children: [
              // Navigation bar
              SizedBox(
                height: 80,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SafeArea(
                    child: NavigationButtonList(controller: _controller),
                  ),
                ),
              ),

              // PageView (with mouse/touch scroll support)
              Expanded(
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                    },
                  ),
                  child: PageView(
                    controller: _controller,
                    scrollDirection: Axis.vertical,
                    children: [
                      const IntroBody(),
                      const About(),
                      const ServicesPage(),
                      const ContactHome(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
