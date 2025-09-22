import 'package:flutter/material.dart';
import 'navigation_button.dart';

class NavigationButtonList extends StatelessWidget {
  const NavigationButtonList({super.key, required this.controller});

  final PageController controller;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 600;
    if (isSmallScreen) {
      // ✅ Small screen → Icon right side me
      return Row(
        children: [
          const Spacer(),
          PopupMenuButton<int>(
            icon: const Icon(Icons.menu, color: Colors.white),
            onSelected: (int page) {
              controller.jumpToPage(page);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 0, child: Text("Home")),
              const PopupMenuItem(value: 1, child: Text("About")),
              const PopupMenuItem(value: 2, child: Text("Services")),
              const PopupMenuItem(value: 3, child: Text("Client")),
              const PopupMenuItem(value: 4, child: Text("Contact Us")),
            ],
          ),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          NavigationButton(title: "Home", page: 0, controller: controller),
          NavigationButton(title: "About", page: 1, controller: controller),
          NavigationButton(title: "Services", page: 2, controller: controller),
          NavigationButton(title: "Client", page: 3, controller: controller),
          NavigationButton(title: "Contact Us", page: 4, controller: controller),
        ],
      );
    }
  }
}
