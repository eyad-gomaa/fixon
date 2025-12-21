import 'package:flutter/material.dart';

class ColorGradientManager {
  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: [
      Color(0xFFE67107), // Primary orange
      Color(0xFFFF9807), // Lighter orange
    ],
  );
}
