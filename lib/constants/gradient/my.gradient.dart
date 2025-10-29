import 'package:flutter/material.dart';

class MyGradient {
  static Gradient get gradientHomeLiveIdol {
    return  LinearGradient(
        stops: [
          0.7,
          1.0
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.transparent, Colors.black.withOpacity(0.7)]);
  }

  static Gradient get gradientLighter {
    return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFEEAEF), Color(0xFFFEEAEF)]);
  }

  static Gradient get gradientMain {
    return const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(0xFFA035F0), Color(0xFFE378B0)]);
  }

  static Gradient get gradientPoint {
    return const LinearGradient(colors: [Color(0xFFEA5A6B), Color(0xFF5A4EF6)]);
  }
}
