import 'package:fawn_dairy_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

Widget customTextField(
  TextEditingController controller,
  String hint, {
  bool obscure = false,
  IconData? prefixIcon,
  Widget? suffixIcon,
}) {
  return SizedBox(
    height: 72,
    child: TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          color: Color(0xff8B97B3),
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),

        prefixIcon: Icon(prefixIcon, color: AppColors.primary),

        suffixIcon: suffixIcon,

        filled: true,

        fillColor: const Color(0xff102348),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 24,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(
            color: const Color(0xff64FFDA).withOpacity(0.35),
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xff64FFDA), width: 1.5),
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
