import 'package:flutter/material.dart';
import 'about_home.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 700;
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        // Background image covering whole screen
        Image.asset(
          "assets/images/background image.png",
          fit: BoxFit.cover,
          height: screenHeight,
          width: screenWidth,
        ),

        // Semi-transparent overlay
        Container(
          height: screenHeight,
          width: screenWidth,
          color: Colors.black.withOpacity(0.3),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: isWideScreen
                ? SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: screenWidth * 0.4,
                    child: Image.asset(
                      "assets/images/images2.png",
                      height: 400,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 40),
                      child: const IntroducationHome(),
                    ),
                  ),
                ],
              ),
            )
                : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  ImageAssetWithHeight(),
                  SizedBox(height: 20),
                  IntroducationHome(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ImageAssetWithHeight extends StatelessWidget {
  const ImageAssetWithHeight({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Image.asset(
      "assets/images/images2.png",
      height: screenHeight * 0.3,
      fit: BoxFit.contain,
    );
  }
}
