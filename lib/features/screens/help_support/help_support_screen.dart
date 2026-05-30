import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Help & Support",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            supportTile(Icons.chat_rounded, "Live Chat"),
            supportTile(Icons.call_rounded, "Call Support"),
            supportTile(Icons.email_rounded, "Email Support"),
            supportTile(Icons.help_rounded, "FAQs"),
          ],
        ),
      ),
    );
  }

  Widget supportTile(
      IconData icon,
      String title,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xff112240),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          Icon(icon, color: const Color(0xff64FFDA)),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Color(0xff94A3B8),
            size: 18,
          ),
        ],
      ),
    );
  }
}