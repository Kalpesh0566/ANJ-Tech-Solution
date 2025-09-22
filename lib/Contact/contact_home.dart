import 'package:flutter/material.dart';

class ContactHome extends StatefulWidget {
  const ContactHome({super.key});

  @override
  State<ContactHome> createState() => _ContactHomeState();
}

class _ContactHomeState extends State<ContactHome> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image
        Positioned.fill(
          child: Image.asset(
            'assets/images/background image.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Container(color: Colors.black.withOpacity(0.3)),
        ),

        // Transparent Scaffold with form
        Scaffold(
          backgroundColor: Colors.transparent,
          body: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final isMobile = maxWidth < 700;
              final formWidth = isMobile ? maxWidth * 0.7 : 300;

              if (isMobile) {
                // 📱 Mobile layout
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 80,bottom: 20),
                        child: Image.asset(
                          'assets/images/image4.png',
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(right: 100),
                        child: Align(
                          alignment: Alignment.topRight,
                          child: _buildForm(formWidth.toDouble(), isMobile: true),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                // 💻 Desktop / Tablet layout
                return Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 200, top: 100),
                        child: Image.asset(
                          'assets/images/image4.png',
                          height: 400,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(right: 130, top: 35),
                        child: _buildForm(formWidth.toDouble(), isMobile: false),
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ),
      ],
    );
  }

  // 📝 Contact form
  Widget _buildForm(double formWidth, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: formWidth),
          child: Column(
            crossAxisAlignment:
            isMobile ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Contact us",
                  style: const TextStyle(fontSize: 25, color: Colors.teal),
                ),
              ),
              const SizedBox(height: 5),

              _buildLabel("Name"),
              const SizedBox(height: 6),
              _buildTextField(_nameController, height: 35),

              const SizedBox(height: 16),

              _buildLabel("Email"),
              const SizedBox(height: 6),
              _buildTextField(_emailController, height: 35),

              const SizedBox(height: 16),

              _buildLabel("Message"),
              const SizedBox(height: 6),
              _buildTextField(_messageController, height: 120, maxLines: 5),

              const SizedBox(height: 20),
            ],
          ),
        ),

        // Send button

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {
                  debugPrint("Name: ${_nameController.text}");
                  debugPrint("Email: ${_emailController.text}");
                  debugPrint("Message: ${_messageController.text}");
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(80, 40),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                child: const Text(
                  "Send",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),


      ],
    );
  }

  // Label
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  // TextField
  Widget _buildTextField(
      TextEditingController controller, {
        double? height,
        int? maxLines,
        bool expands = false,
      }) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: TextField(
        controller: controller,
        maxLines: maxLines ?? 1,
        expands: expands,
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withOpacity(0.85),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
