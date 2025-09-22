import 'package:flutter/material.dart';
import 'package:my_flutter_demo_project/Service/services_list.dart';
import 'package:my_flutter_demo_project/Service/srvices_list.dart';

class ServicesHomePage extends StatelessWidget {
  const ServicesHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;

        bool isMobile = screenWidth < 600;
        bool isTablet = screenWidth >= 600 && screenWidth < 1000;
        bool isDesktop = screenWidth >= 1000;

        // Responsive padding
        double horizontalPadding = isMobile
            ? 30
            : isTablet
            ? 40
            : 100;

        // Max text width and extra right margin on desktop
        double maxTextWidth = isDesktop ? 700 : double.infinity;
        double extraRightSpace = isDesktop ? 100 : 70;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 80),
                    child: Text(
                      "Core Services",
                      style: TextStyle(
                        fontSize: isMobile ? 22 : 25,
                        color: Colors.teal,

                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(right: extraRightSpace),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxTextWidth),
                    child: Text(
                      services[0].description,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(fontSize: 17, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(right: extraRightSpace),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxTextWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(
                        page.length,
                            (index) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            page[index].label,
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
