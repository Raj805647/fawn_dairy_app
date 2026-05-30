import 'package:flutter/material.dart';

class MyPerformanceScreen extends StatelessWidget {
  const MyPerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "My Performance",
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
            buildStatCard(
              "Monthly Revenue",
              "₹12.4L",
              Icons.trending_up_rounded,
              const Color(0xff10B981),
            ),

            buildStatCard(
              "Conversion Rate",
              "92%",
              Icons.bar_chart_rounded,
              const Color(0xff64FFDA),
            ),

            buildStatCard(
              "Leads Closed",
              "48",
              Icons.check_circle_rounded,
              const Color(0xff9D4EDD),
            ),

            buildStatCard(
              "Calls Made",
              "124",
              Icons.call_rounded,
              const Color(0xffF97316),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xff112240),

        borderRadius: BorderRadius.circular(24),

        border: Border.all(
          color: const Color(0xff334155),
        ),
      ),

      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,

            decoration: BoxDecoration(
              color: color.withOpacity(0.12),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  value,

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}