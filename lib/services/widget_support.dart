import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle headlineTextStyle(double size) {
    return TextStyle(
      color: Colors.white,
      fontSize: size,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle greenTextStyle(double size) {
    return TextStyle(
      color: Color(0xff2c3925),
      fontSize: size,
      fontWeight: FontWeight.bold,
    );
  }
}
