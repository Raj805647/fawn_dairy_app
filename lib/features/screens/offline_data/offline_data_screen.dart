import 'package:flutter/material.dart';

class OfflineDataScreen extends StatelessWidget {
  const OfflineDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Offline Data",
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
            buildTile(
              Icons.storage_rounded,
              "Cached Leads",
              "124 Saved",
            ),

            buildTile(
              Icons.download_rounded,
              "Reports",
              "18 Downloaded",
            ),

            buildTile(
              Icons.sync_rounded,
              "Last Sync",
              "2 minutes ago",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTile(
      IconData icon,
      String title,
      String subtitle,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  subtitle,

                  style: const TextStyle(
                    color: Color(0xff94A3B8),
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