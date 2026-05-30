import 'package:flutter/material.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Personal Information",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xff112240),

                borderRadius: BorderRadius.circular(28),

                border: Border.all(
                  color: const Color(0xff334155),
                ),
              ),

              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 110,
                        height: 110,

                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,

                          gradient: LinearGradient(
                            colors: [
                              Color(0xff64FFDA),
                              Color(0xff9D4EDD),
                            ],
                          ),
                        ),

                        child: const Center(
                          child: Text(
                            "A",

                            style: TextStyle(
                              color: Color(0xff0A192F),
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 4,
                        right: 4,

                        child: Container(
                          padding: const EdgeInsets.all(8),

                          decoration: const BoxDecoration(
                            color: Color(0xff64FFDA),
                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.camera_alt_rounded,
                            color: Color(0xff0A192F),
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  buildInfoTile(
                    Icons.person_rounded,
                    "Full Name",
                    "Alex Johnson",
                  ),

                  buildInfoTile(
                    Icons.email_rounded,
                    "Email",
                    "alex@gmail.com",
                  ),

                  buildInfoTile(
                    Icons.phone_rounded,
                    "Phone",
                    "+91 9876543210",
                  ),

                  buildInfoTile(
                    Icons.work_rounded,
                    "Designation",
                    "Sales Manager",
                  ),

                  buildInfoTile(
                    Icons.location_on_rounded,
                    "Location",
                    "Mumbai, India",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoTile(
      IconData icon,
      String title,
      String value,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: const Color(0xff334155),
        ),
      ),

      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              color: const Color(0xff64FFDA).withOpacity(0.12),

              borderRadius: BorderRadius.circular(16),
            ),

            child: const Icon(
              Icons.person,
              color: Color(0xff64FFDA),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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