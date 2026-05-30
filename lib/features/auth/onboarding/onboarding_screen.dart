import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/utils.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/help_widget.dart';
import 'onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnboardingProvider>();

    final page = pages[provider.currentPage];

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.background,
              AppColors.darkBlue,
              AppColors.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            child: Column(
              children: [
                /// SKIP
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                /// CENTER CONTENT
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        page["emoji"]!,
                        style: const TextStyle(fontSize: 90),
                      ),

                      spaceHeight(30),

                      ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [
                              AppColors.primary,
                              AppColors.secondary,
                            ],
                          ).createShader(bounds);
                        },
                        child: Text(
                          page["title"]!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.heading.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      spaceHeight(18),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          page["subtitle"]!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body,
                        ),
                      ),
                    ],
                  ),
                ),

                /// INDICATOR
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    pages.length,
                        (index) {
                      bool isActive = index == provider.currentPage;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 30 : 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isActive
                              ? AppColors.primary
                              : Colors.white24,
                        ),
                      );
                    },
                  ),
                ),

                spaceHeight(40),

                /// BUTTONS
                Row(
                  children: [
                    if (provider.currentPage > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: provider.previousPage,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: AppColors.primary,
                              width: 2,
                            ),
                            minimumSize: const Size(double.infinity, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          child: const Text(
                            "Back",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                    if (provider.currentPage > 0) spaceWidth(16),

                    Expanded(
                      flex: provider.currentPage == 0 ? 1 : 1,
                      child: customGradientButton(
                        text: provider.currentPage ==
                            pages.length - 1
                            ? "Get Started"
                            : "Next",
                        onTap: provider.nextPage,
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