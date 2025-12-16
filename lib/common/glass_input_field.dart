import 'dart:ui';

import 'package:flutter/material.dart';

Widget glassInputField({
  required IconData icon,
  required String hint,
  bool obscureText = false,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(30),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2), // frosted white
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: TextField(
          obscureText: obscureText,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: Icon(icon, color: Colors.white),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
            contentPadding: EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ),
    ),
  );
}
