import 'dart:ui';

import 'package:fawn_dairy_app/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils.dart';
import '../../../widget/help_widget.dart';
import 'bottom_nav_bar_provider.dart';

class BottomNavBarScreen extends StatelessWidget {
  const BottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BottomNavBarProvider>();

    return Scaffold(
      extendBody: true,

      body: navItems[provider.currentIndex]['screen'],

      bottomNavigationBar: Container(
        height: 82,
        margin: const EdgeInsets.only(left: 14, right: 14, bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xff112240).withOpacity(0.88),

          borderRadius: BorderRadius.circular(28),

          border: Border.all(color: const Color(0xff334155), width: 1),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: List.generate(navItems.length, (index) {
            final item = navItems[index];

            final bool isActive = provider.currentIndex == index;

            return GestureDetector(
              onTap: () {
                  provider.changeIndex(index);
              },

              behavior: HitTestBehavior.opaque,

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),

                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                ),

                child: InkWell(
                  onTap: () {
                    if (item['label'] == 'AI') {
                      provider.navigateTo(
                        context,
                        RouteNames.aiScreen,
                      );
                    } else {
                      provider.changeIndex(index);
                    }
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(
                        item["icon"],

                        size: 25,

                        color: isActive ? AppColors.primary : Colors.white,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        item["label"],

                        style: TextStyle(
                          fontSize: 11,

                          fontWeight: FontWeight.w600,

                          color: isActive
                              ? Colors.white
                              : const Color(0xff94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
