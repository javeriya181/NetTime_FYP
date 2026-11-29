import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color border = Color(0xFF2C2C2C);
  static const Color primaryYellow = Color(0xFFFFD600);
  static const Color textWhite = Colors.white;
  static const Color textGrey = Color(0xFF9E9E9E);

  // Slot Status Colors
  static const Color statusGreen = Color(0xFF10B981);
  static const Color statusRed = Color(0xFFEF4444);
}

class NetTimeLogoText extends StatelessWidget {
  final double fontSize;
  const NetTimeLogoText({super.key, this.fontSize = 22});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        children: const [
          TextSpan(text: 'Net', style: TextStyle(color: AppColors.textWhite)),
          TextSpan(text: 'Time', style: TextStyle(color: AppColors.primaryYellow)),
        ],
      ),
    );
  }
}