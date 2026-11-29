

import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String selectedStyle = 'Singles';
  final List<String> playStyles = ['Singles', 'Doubles', 'Both'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back, color: AppColors.textGrey, size: 18),
                        SizedBox(width: 6),
                        Text('Back', style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const NetTimeLogoText(fontSize: 22),
                  const Spacer(),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 50),
              const Text(
                'Create account',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Set up your player profile to join arenas and book courts.',
                style: TextStyle(color: AppColors.textGrey, fontSize: 13),
              ),
              const SizedBox(height: 28),
              const Text('Full Name', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              const SizedBox(height: 8),
              _buildInputField('Momin Irfan'),
              const SizedBox(height: 18),
              const Text('Email Address', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              const SizedBox(height: 8),
              _buildInputField('momin@nettime.app'),
              const SizedBox(height: 18),
              const Text('Password', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              const SizedBox(height: 8),
              _buildInputField('••••••••••••', isPassword: true),
              const SizedBox(height: 20),
              const Text(
                'Preferred Play Style',
                style: TextStyle(color: AppColors.textGrey, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Row(
                children: playStyles.map((style) {
                  final bool isSelected = selectedStyle == style;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: style != 'Both' ? 10 : 0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedStyle = style;
                          });
                        },
                        child: Container(
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryYellow.withOpacity(0.15)
                                : AppColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected ? AppColors.primaryYellow : AppColors.border,
                            ),
                          ),
                          child: Text(
                            style,
                            style: TextStyle(
                              color: isSelected ? AppColors.primaryYellow : AppColors.textGrey,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryYellow,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const HomeScreen()),
  );
                  },
                  child: const Text(
                    'Create Player Account',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: AppColors.primaryYellow,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String hint, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: AppColors.textWhite),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryYellow),
        ),
      ),
    );
  }
}