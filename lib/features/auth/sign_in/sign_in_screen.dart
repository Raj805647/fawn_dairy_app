import 'package:fawn_dairy_app/features/auth/sign_in/sign_in_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../routes/route_names.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignInProvider>();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff0A192F), Color(0xff1E2A47)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              const SizedBox(height: 40),

              /// LOGO
              const Text(
                "T",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [Color(0xff64FFDA), Color(0xff9D4EDD)],
                  ).createShader(bounds);
                },
                child: const Text(
                  "Teknowxa Growth OS",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              /// EMAIL FIELD
              customTextField(
                provider.emailController,
                'Email or Phone',
                prefixIcon: Icons.email_outlined,
              ),

              const SizedBox(height: 18),

              /// PASSWORD FIELD
              customTextField(
                provider.passwordController,
                "Password",
                obscure: !provider.showPassword,
                prefixIcon: Icons.lock_outline,
                suffixIcon: GestureDetector(
                  onTap: provider.togglePassword,
                  child: Icon(
                    provider.showPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: const Color(0xff8B97B3),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// BIOMETRIC
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.fingerprint, color: Color(0xff64FFDA), size: 28),

                  SizedBox(width: 8),

                  Text(
                    "Use biometric login",
                    style: TextStyle(color: Color(0xff94A3B8), fontSize: 14),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// FORGOT PASSWORD
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: ()=> provider.navigateTo(context, RouteNames.forgotPasswordScreen),
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: Color(0xff64FFDA),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// LOGIN BUTTON
              customGradientButton(
                text: "Login",
                onTap: () => provider.navigateTo(context, RouteNames.bottomNavigationScreen),
              ),

              const SizedBox(height: 36),

              /// DIVIDER
              Row(
                children: const [
                  Expanded(child: Divider(color: Color(0xff334155))),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "OR",
                      style: TextStyle(color: Color(0xff94A3B8)),
                    ),
                  ),

                  Expanded(child: Divider(color: Color(0xff334155))),
                ],
              ),

              const SizedBox(height: 30),

              /// SOCIAL BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialLoginButton("G"),
                  const SizedBox(width: 16),
                  socialLoginButton("A"),
                  const SizedBox(width: 16),
                  socialLoginButton("M"),
                ],
              ),

              const SizedBox(height: 40),

              /// CREATE ACCOUNT
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "New to Teknowxa? ",
                    style: TextStyle(color: Color(0xff94A3B8)),
                  ),

                  GestureDetector(
                    onTap: () => provider.navigateTo(context, RouteNames.signUpScreen),
                    child: const Text(
                      "Create Account",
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
    );
  }

  Widget socialLoginButton(String text) {
    return Container(
      width: 64,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff64FFDA),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
