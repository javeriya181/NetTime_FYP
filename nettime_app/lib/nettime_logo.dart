import 'package:flutter/material.dart';

class NetTimeLogo extends StatelessWidget {
  final double height;
  const NetTimeLogo({super.key, this.height = 48});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Image.asset(
      isDark ? 'assets/logo_dark.png' : 'assets/logo_light.png',
      height: height,
      fit: BoxFit.contain,
    );
  }
}