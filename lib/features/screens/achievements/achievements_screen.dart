import 'package:flutter/material.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = [
      "🏆 Top Performer 2025",
      "🔥 100 Leads Closed",
      "⭐ Best Team Leader",
      "💰 Highest Revenue Award",
    ];

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Achievements",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),

        itemCount: achievements.length,

        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 14),

            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: const Color(0xff112240),

              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: const Color(0xff334155),
              ),
            ),

            child: Text(
              achievements[index],

              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        },
      ),
    );
  }
}