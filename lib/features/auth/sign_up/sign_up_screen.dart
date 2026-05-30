import 'package:fawn_dairy_app/core/constants/app_icons.dart';
import 'package:fawn_dairy_app/features/auth/sign_up/sign_up_provider.dart';
import 'package:fawn_dairy_app/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../widget/custom_button.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignUpProvider>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff0A192F),
              Color(0xff1E2A47),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 32,
            ),
            child: Column(
              children: [
                const SizedBox(height: 30),

                /// LOGO
                const Text(
                  "T",
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                spaceHeight(12),

                /// TITLE
                ShaderMask(
                  shaderCallback: (bounds) {
                    return const LinearGradient(
                      colors: [
                        Color(0xff64FFDA),
                        Color(0xff9D4EDD),
                      ],
                    ).createShader(bounds);
                  },
                  child: const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                spaceHeight(10),

                const Text(
                  "Join Teknowxa Growth OS",
                  style: TextStyle(
                    color: Color(0xff94A3B8),
                    fontSize: 15,
                  ),
                ),

                spaceHeight(40),

                /// NAME
                customTextField(
                  provider.nameController,
                  "Full Name",
                ),

                spaceHeight(18),

                /// EMAIL
                customTextField(
                  provider.emailController,
                  "Email or Phone",
                ),

                spaceHeight(18),

                /// PASSWORD
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    customTextField(
                      provider.passwordController,
                      "Password",
                      obscure: !provider.showPassword,
                    ),

                    Padding(
                      padding:
                      const EdgeInsets.only(right: 18),
                      child: GestureDetector(
                        onTap:
                        provider.togglePassword,
                        child: Icon(
                          provider.showPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color:
                          const Color(0xff94A3B8),
                        ),
                      ),
                    ),
                  ],
                ),

                spaceHeight(18),

                /// CONFIRM PASSWORD
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    customTextField(
                      provider
                          .confirmPasswordController,
                      "Confirm Password",
                      obscure:
                      !provider.showConfirmPassword,
                    ),

                    Padding(
                      padding:
                      const EdgeInsets.only(right: 18),
                      child: GestureDetector(
                        onTap: provider
                            .toggleConfirmPassword,
                        child: Icon(
                          provider.showConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color:
                          const Color(0xff94A3B8),
                        ),
                      ),
                    ),
                  ],
                ),

                spaceHeight(28),

                /// SIGNUP BUTTON
                customGradientButton(
                  text: "Create Account",
                  onTap: () => provider.navigateTo(context, RouteNames.bottomNavigationScreen),
                ),

                spaceHeight(35),

                /// DIVIDER
                Row(
                  children: const [
                    Expanded(
                      child: Divider(
                        color: Color(0xff334155),
                      ),
                    ),

                    Padding(
                      padding:
                      EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Text(
                        "OR",
                        style: TextStyle(
                          color: Color(0xff94A3B8),
                        ),
                      ),
                    ),

                    Expanded(
                      child: Divider(
                        color: Color(0xff334155),
                      ),
                    ),
                  ],
                ),

                spaceHeight(30),

                /// SOCIAL LOGIN
                Row(
                  children: [
                    Expanded(
                      child: socialButton(
                        icon: AppIcons.googleIcon,
                        text: "Google",
                      ),
                    ),

                    spaceWidth(14),

                    Expanded(
                      child: socialButton(
                        icon:AppIcons.appleIcon,
                        text: "Apple",
                      ),
                    ),
                  ],
                ),

                spaceHeight(35),

                /// LOGIN
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(
                        color: Color(0xff94A3B8),
                      ),
                    ),

                    GestureDetector(
                      onTap: () => provider.navigateTo(context, RouteNames.signInScreen),
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Color(0xff64FFDA),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}