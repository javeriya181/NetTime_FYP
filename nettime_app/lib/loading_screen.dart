import 'nettime_logo.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'login_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            const NetTimeLogo(height:85),
            const SizedBox(height: 18),
            const NetTimeLogoText(fontSize: 32),
            const SizedBox(height: 8),
            const Text(
              'Court Booking & Competitive Elo',
              style: TextStyle(color: AppColors.textGrey, fontSize: 13),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 90),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const LinearProgressIndicator(
                  value: 0.65,
                  minHeight: 5,
                  backgroundColor: AppColors.surface,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Syncing live court schedules...',
              style: TextStyle(color: AppColors.textGrey, fontSize: 12),
            ),
            const SizedBox(height: 45),
          ],
        ),
      ),
    );
  }
}