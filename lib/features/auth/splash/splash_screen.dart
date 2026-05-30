import 'dart:math';

import 'package:fawn_dairy_app/features/auth/splash/splash_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widget/help_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController glowController;
  late AnimationController floatController;
  late AnimationController rotateController;
  late AnimationController pulseController;

  @override
  void initState() {
    super.initState();

    context.read<SplashProvider>().initialize(context);

    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    glowController.dispose();
    floatController.dispose();
    rotateController.dispose();
    pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          glowController,
          floatController,
          rotateController,
          pulseController,
        ]),
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xff071120),
                  Color(0xff0A192F),
                  Color(0xff1E3A8A),
                  Color(0xff9D4EDD),
                ],
              ),
            ),
            child: Stack(
              children: [
                /// BACKGROUND CIRCLES
                Positioned(
                  top: -120,
                  left: -60,
                  child: animatedCircle(
                    size: 260,
                    color: const Color(0xff64FFDA).withOpacity(0.10),
                    animation: glowController,
                  ),
                ),

                Positioned(
                  bottom: -100,
                  right: -40,
                  child: animatedCircle(
                    size: 240,
                    color: const Color(0xff9D4EDD).withOpacity(0.14),
                    animation: pulseController,
                  ),
                ),

                Positioned(
                  top: 140,
                  right: 30,
                  child: floatingDot(size: 18, animation: floatController),
                ),

                Positioned(
                  bottom: 180,
                  left: 40,
                  child: floatingDot(size: 12, animation: pulseController),
                ),

                Positioned(
                  top: 250,
                  left: 80,
                  child: floatingDot(size: 8, animation: glowController),
                ),

                /// CENTER CONTENT
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// ROTATING GLOW RING
                      Transform.rotate(
                        angle: rotateController.value * pi * 2,
                        child: Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: SweepGradient(
                              colors: [
                                const Color(0xff64FFDA).withOpacity(0.1),
                                const Color(0xff64FFDA),
                                const Color(0xff9D4EDD),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Transform.translate(
                              offset: Offset(
                                0,
                                sin(floatController.value * pi * 2) * 10,
                              ),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 400),
                                width: 130,
                                height: 130,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.06),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.1),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xff64FFDA,
                                      ).withOpacity(glowController.value * 0.7),
                                      blurRadius: 40,
                                      spreadRadius: 6,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Text(
                                    "T",
                                    style: TextStyle(
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      spaceHeight(45),

                      /// APP NAME
                      ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [Color(0xff64FFDA), Color(0xff9D4EDD)],
                          ).createShader(bounds);
                        },
                        child: const Text(
                          "Teknowxa Growth OS",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      spaceHeight(14),

                      AnimatedOpacity(
                        opacity: glowController.value,
                        duration: const Duration(milliseconds: 600),
                        child: const Text(
                          "AI Powered Business Ecosystem",
                          style: TextStyle(
                            color: Color(0xff94A3B8),
                            fontSize: 16,
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      spaceHeight(60),

                      /// LOADER
                      SizedBox(
                        width: 120,
                        child: LinearProgressIndicator(
                          minHeight: 5,
                          borderRadius: BorderRadius.circular(30),
                          backgroundColor: Colors.white10,
                          valueColor: const AlwaysStoppedAnimation(
                            Color(0xff64FFDA),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget animatedCircle({
    required double size,
    required Color color,
    required Animation animation,
  }) {
    return Transform.scale(
      scale: 0.9 + (animation.value * 0.2),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }

  Widget floatingDot({required double size, required Animation animation}) {
    return Transform.translate(
      offset: Offset(0, sin(animation.value * pi * 2) * 12),
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xff64FFDA),
        ),
      ),
    );
  }
}
