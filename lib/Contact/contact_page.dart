import 'package:flutter/material.dart';
import 'contact_home.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        ContactHome(),
      ],
    );



  }
}
