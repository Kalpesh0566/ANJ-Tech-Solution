import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(
            "assets/images/background image.png",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Container(
            color: Colors.black.withOpacity(0.3),
          ),
          Image.network("assets/images/image4.png")
        ],
        
      ),
    );
  }
}
/*
Expanded(child: Image.network("assets/images/image 6.png",)),*/
