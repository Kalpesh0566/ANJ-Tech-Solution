import 'package:flutter/material.dart';

class IntroBody extends StatelessWidget {
  const IntroBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isSmallScreen = screenWidth < 600;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(2),
      child: isSmallScreen
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(),
                  child: Image.asset(
                    "assets/images/image 6.png",
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextContent(TextAlign.right, isSmallScreen),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  flex: 1,
                  child: Image.asset(
                    "assets/images/image 6.png",
                    height:
                        MediaQuery.of(context).size.width *
                        0.3, // responsive height
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right:
                          MediaQuery.of(context).size.width *
                          0.10,
                    ),
                    child: _buildTextContent(TextAlign.right, isSmallScreen),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTextContent(TextAlign textAlign, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: textAlign == TextAlign.end
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.end,
      children: [
        Image.asset("assets/images/anj1.png", height: 60, fit: BoxFit.contain),
        const SizedBox(height: 10),
        const Text(
          "TECH SOLUTION",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        RichText(
          textAlign: textAlign,
          text: const TextSpan(
            style: TextStyle(fontSize: 30, color: Colors.white),
            children: [
              TextSpan(
                text: "Tech solution and support\n",
                style: TextStyle(
                  color: Colors.teal,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(text: "ERP Consultancy", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "We are committed to transforming businesses\n"
          "through innovative technology and forward-thinking strategies.",
          textAlign: textAlign,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
        const SizedBox(height: 20),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.white),
            minimumSize: const Size(80, 40),
          ),
          child: const Text(
            "Get Started",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
