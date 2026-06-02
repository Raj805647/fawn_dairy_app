import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A192F),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 20,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),

              child: Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),

                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(
                    color: const Color(0xff334155),
                  ),
                ),

                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),

            const SizedBox(height: 40),

            Center(
              child: Container(
                width: 100,
                height: 100,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff64FFDA),
                      Color(0xff9D4EDD),
                    ],
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: const Color(
                        0xff64FFDA,
                      ).withOpacity(0.25),

                      blurRadius: 25,
                      spreadRadius: 2,
                    ),
                  ],
                ),

                child: const Icon(
                  Icons.lock_reset_rounded,
                  size: 45,
                  color: Color(0xff0A192F),
                ),
              ),
            ),

            const SizedBox(height: 32),

            const Center(
              child: Text(
                "Forgot Password?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: Text(
                "Don't worry! Enter your registered email address and we'll send you a password reset link.",
                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Email Address",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              height: 60,

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                borderRadius: BorderRadius.circular(18),

                border: Border.all(
                  color: const Color(0xff334155),
                ),
              ),

              child: TextField(
                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(
                  border: InputBorder.none,

                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: Color(0xff64FFDA),
                  ),

                  hintText: "Enter your email",

                  hintStyle: TextStyle(
                    color: Colors.white.withOpacity(0.4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            GestureDetector(
              onTap: () {
                // Send reset email
              },

              child: Container(
                height: 58,

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff64FFDA),
                      Color(0xff9D4EDD),
                    ],
                  ),

                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      color: const Color(
                        0xff64FFDA,
                      ).withOpacity(0.25),

                      blurRadius: 18,
                    ),
                  ],
                ),

                child: const Center(
                  child: Text(
                    "Send Reset Link",

                    style: TextStyle(
                      color: Color(0xff0A192F),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },

                child: const Text(
                  "Back to Login",

                  style: TextStyle(
                    color: Color(0xff64FFDA),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}