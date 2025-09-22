import 'package:flutter/material.dart';
import 'about_home_list.dart';

class IntroducationHome extends StatelessWidget {
  const IntroducationHome({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    if (isMobile) {
      return Padding(
        padding: const EdgeInsets.only(right: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              "About",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, color: Colors.teal),
            ),
            const SizedBox(height: 10),
            Text(
              introducation[0].text,
              textAlign: TextAlign.justify,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    } else {
      // Desktop/tablet layout
      return Padding(
        padding: const EdgeInsets.only(right: 75, top: 35, left: 60),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(width: 40),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "About",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 25, color: Colors.teal),
                  ),
                  const SizedBox(height: 17),
                  Text(
                    introducation[0].text,
                    textAlign: TextAlign.justify, // ✅ Justified on large screens too
                    style: const TextStyle(color: Colors.white, fontSize: 17),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
