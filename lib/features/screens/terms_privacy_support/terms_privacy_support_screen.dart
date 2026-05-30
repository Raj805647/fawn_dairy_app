import 'package:flutter/material.dart';

class TermsPrivacyScreen extends StatelessWidget {
  const TermsPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Terms & Privacy",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Container(
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: const Color(0xff112240),

            borderRadius: BorderRadius.circular(24),
          ),

          child: const Text(
            "This is a demo Terms & Privacy screen. "
                "All your data is securely encrypted and protected.",

            style: TextStyle(
              color: Colors.white,
              height: 1.6,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}