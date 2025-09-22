import 'package:flutter/material.dart';

class NavigationButton extends StatelessWidget {
  final String title;
  final int page;
  final PageController controller;

  const NavigationButton({
    super.key,
    required this.title,
    required this.page,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        controller.jumpToPage(page);
      },
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}
