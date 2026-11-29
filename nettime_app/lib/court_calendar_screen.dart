import 'dart:async';
import 'package:flutter/material.dart';
import 'app_theme.dart';

class CourtCalendarScreen extends StatefulWidget {
  const CourtCalendarScreen({super.key});

  @override
  State<CourtCalendarScreen> createState() => _CourtCalendarScreenState();
}

class _CourtCalendarScreenState extends State<CourtCalendarScreen> {
  int selectedDateIndex = 0;
  String selectedCourtFilter = 'All Courts';

  final List dates = [
    {'day': 'MON', 'date': '23'},
    {'day': 'TUE', 'date': '24'},
    {'day': 'WED', 'date': '25'},
    {'day': 'THU', 'date': '26'},
    {'day': 'FRI', 'date': '27'},
  ];

  final List<String> courtFilters = [
    'All Courts',
    'Court 1 (Pro)',
    'Court 2 (Wood)',
    'Court 3 (Std)',
  ];

  final List slots = [
    {
      'time': '5:00 PM – 6:00 PM',
      'court': 'Court 1 • Synthetic Pro',
      'rate': 1500,
      'status': 'Available',
    },
    {
      'time': '6:00 PM – 7:00 PM',
      'court': 'Court 2 • Wooden Floor',
      'rate': 1800,
      'status': 'Booked',
    },
    {
      'time': '7:00 PM – 8:00 PM',
      'court': 'Court 1 • Synthetic Pro',
      'rate': 1500,
      'status': 'Available',
    },
    {
      'time': '7:00 PM – 8:00 PM',
      'court': 'Court 3 • Synthetic Std',
      'rate': 1200,
      'status': 'Available',
    },
    {
      'time': '8:00 PM – 9:00 PM',
      'court': 'Court 2 • Wooden Floor',
      'rate': 1800,
      'status': 'Locked',
    },
  ];

  void _openCheckoutModal(int index) {
    final slot = slots[index];
    String matchType = 'Casual Match';
    int secondsRemaining = 299; // 04:59 live row-lock countdown
    Timer? countdownTimer;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            countdownTimer ??= Timer.periodic(const Duration(seconds: 1), (t) {
              if (secondsRemaining > 0) {
                setModalState(() => secondsRemaining--);
              } else {
                t.cancel();
                if (Navigator.canPop(ctx)) Navigator.pop(ctx);
              }
            });

            final mins = (secondsRemaining ~/ 60).toString().padLeft(2, '0');
            final secs = (secondsRemaining % 60).toString().padLeft(2, '0');

            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Drag Handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  // Header + Live 5-Min Row-Lock Timer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Confirm Court Slot',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryYellow.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.primaryYellow.withOpacity(0.6),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.lock_clock,
                              color: AppColors.primaryYellow,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$mins:$secs',
                              style: const TextStyle(
                                color: AppColors.primaryYellow,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Court & Time Info Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slot['court'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${dates[selectedDateIndex]['day']}, ${dates[selectedDateIndex]['date']} Nov • ${slot['time']}',
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Match Format Selector
                  const Text(
                    'Select Match Type',
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: ['Casual Match', 'Ranked (+Elo)'].map((type) {
                      final isSelected = matchType == type;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setModalState(() => matchType = type),
                          child: Container(
                            margin: EdgeInsets.only(
                              right: type == 'Casual Match' ? 10 : 0,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryYellow.withOpacity(0.15)
                                  : AppColors.background,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primaryYellow
                                    : AppColors.border,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              type,
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.primaryYellow
                                    : Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Total Amount Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Payable at Arena Counter',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'Rs. ${slot['rate']}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Confirm Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryYellow,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        countdownTimer?.cancel();
                        Navigator.pop(ctx);
                        setState(() {
                          slots[index]['status'] = 'Booked';
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: const Color(0xFF13261E),
                            content: Text(
                              '✓ ${slot['court']} booked ($matchType)!',
                              style: const TextStyle(color: Color(0xFF34D399)),
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Confirm Booking',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() => countdownTimer?.cancel());
  }

  @override
  Widget build(BuildContext context) {
    final filteredSlots = selectedCourtFilter == 'All Courts'
        ? slots
        : slots.where((s) {
            if (selectedCourtFilter.contains('Court 1')) {
              return s['court'].toString().contains('Court 1');
            }
            if (selectedCourtFilter.contains('Court 2')) {
              return s['court'].toString().contains('Court 2');
            }
            return s['court'].toString().contains('Court 3');
          }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SmashZone Badminton',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Select a green slot to lock & reserve',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF13261E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF34D399).withOpacity(0.4),
                      ),
                    ),
                    child: const Row(
                      children: [
                        CircleAvatar(
                          radius: 3.5,
                          backgroundColor: Color(0xFF34D399),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Live',
                          style: TextStyle(
                            color: Color(0xFF34D399),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Horizontal Date Picker
              SizedBox(
                height: 68,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: dates.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final isSelected = selectedDateIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedDateIndex = index),
                      child: Container(
                        width: 60,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryYellow
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primaryYellow
                                : AppColors.border,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              dates[index]['day']!,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.black
                                    : AppColors.textGrey,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dates[index]['date']!,
                              style: TextStyle(
                                color: isSelected ? Colors.black : Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Court Filter Chips
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: courtFilters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final filter = courtFilters[index];
                    final isSelected = selectedCourtFilter == filter;
                    return GestureDetector(
                      onTap: () => setState(() => selectedCourtFilter = filter),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryYellow.withOpacity(0.15)
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primaryYellow
                                : AppColors.border,
                          ),
                        ),
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.primaryYellow
                                : AppColors.textGrey,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              // Time Slots List
              Expanded(
                child: ListView.separated(
                  itemCount: filteredSlots.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, idx) {
                    final slot = filteredSlots[idx];
                    final originalIndex = slots.indexOf(slot);
                    final status = slot['status'] as String;

                    Color badgeBg;
                    Color badgeText;
                    if (status == 'Available') {
                      badgeBg = const Color(0xFF13261E);
                      badgeText = const Color(0xFF34D399);
                    } else if (status == 'Locked') {
                      badgeBg = AppColors.primaryYellow.withOpacity(0.15);
                      badgeText = AppColors.primaryYellow;
                    } else {
                      badgeBg = const Color(0xFF2B171A);
                      badgeText = const Color(0xFFFB7185);
                    }

                    return GestureDetector(
                      onTap: status == 'Available'
                          ? () => _openCheckoutModal(originalIndex)
                          : null,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: status == 'Available'
                                ? const Color(0xFF34D399).withOpacity(0.35)
                                : AppColors.border,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  slot['time'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${slot['court']} • Rs. ${slot['rate']}',
                                  style: const TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  color: badgeText,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}