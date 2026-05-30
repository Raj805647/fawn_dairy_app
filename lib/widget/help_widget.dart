import 'package:flutter/material.dart';

SizedBox spaceHeight(double height) {
  return SizedBox(height: height);
}

SizedBox spaceWidth(double width) {
  return SizedBox(width: width);
}

Widget glassCard({
  required Widget child,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 18,
    ),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.06),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(
        color: Colors.white.withOpacity(0.08),
      ),
    ),
    child: child,
  );
}