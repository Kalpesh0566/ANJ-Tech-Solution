import 'package:flutter/material.dart';
import 'package:my_flutter_demo_project/Service/services_home_page.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset( // ✅ Use asset not network
            "assets/images/background image.png",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Container(
            color: Colors.black.withOpacity(0.3),
          ),

          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                // ✅ Desktop/tablet: Row layout
                return Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Image.asset(
                          "assets/images/images1.png",
                          height: 400,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ServicesHomePage(),
                    ),
                  ],
                );
              } else {
                // ✅ Mobile: Column layout
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          "assets/images/images1.png",
                          height: 300,
                          fit: BoxFit.contain,
                        ),
                      ),
                      ServicesHomePage(),
                    ],
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
