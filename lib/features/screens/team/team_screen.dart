import 'package:flutter/material.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final team = [
      "Raj Sharma",
      "Priya Patel",
      "Amit Verma",
      "Neha Singh",
    ];

    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "My Team",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(18),

        itemCount: team.length,

        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.all(14),

            tileColor: const Color(0xff112240),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            leading: CircleAvatar(
              backgroundColor: const Color(0xff64FFDA),

              child: Text(
                team[index][0],
                style: const TextStyle(
                  color: Color(0xff0A192F),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            title: Text(
              team[index],

              style: const TextStyle(color: Colors.white),
            ),

            subtitle: const Text(
              "Sales Executive",

              style: TextStyle(
                color: Color(0xff94A3B8),
              ),
            ),
          );
        },
      ),
    );
  }
}