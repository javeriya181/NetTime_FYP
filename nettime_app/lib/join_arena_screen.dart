import 'package:flutter/material.dart';
import 'app_theme.dart';

class JoinArenaScreen extends StatefulWidget {
  const JoinArenaScreen({super.key});

  @override
  State<JoinArenaScreen> createState() => _JoinArenaScreenState();
}

class _JoinArenaScreenState extends State<JoinArenaScreen> {
  final TextEditingController _codeController =
      TextEditingController(text: 'SMASH-2026-PK');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back, color: AppColors.textGrey, size: 18),
                    SizedBox(width: 6),
                    Text('Back',
                        style:
                            TextStyle(color: AppColors.textGrey, fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 80),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.primaryYellow.withOpacity(0.4)),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '#',
                  style: TextStyle(
                    color: AppColors.primaryYellow,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Join your arena',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter the private invite code provided by your facility admin to unlock courts and leaderboards.',
                style: TextStyle(
                    color: AppColors.textGrey, fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 28),
              const Text(
                'Facility Invite Code',
                style: TextStyle(color: AppColors.textGrey, fontSize: 12),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _codeController,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3.0,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: AppColors.primaryYellow),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                        color: AppColors.primaryYellow, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  "Ask the front desk if you don't have a code.",
                  style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
              ),
              const SizedBox(height: 24),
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
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Unlocked Facility: ${_codeController.text}'),
                        backgroundColor: AppColors.surface,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Unlock Facility',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const Spacer(),
              const Center(
                child: Text(
                  'Multi-tenant isolated access',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 11),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}