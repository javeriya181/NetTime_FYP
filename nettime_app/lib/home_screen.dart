import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'court_calendar_screen.dart';
import 'my_bookings_screen.dart';
import 'elo_rank_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const CourtCalendarScreen(),
      MyBookingsScreen(
        onBookSlotTap: () => setState(() => _currentIndex = 0),
      ),
      const EloRankScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: AppColors.background,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primaryYellow,
          unselectedItemColor: AppColors.textGrey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Calendar'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Bookings'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Elo Rank'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}