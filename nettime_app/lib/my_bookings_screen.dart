import 'package:flutter/material.dart';
import 'app_theme.dart';

class MyBookingsScreen extends StatefulWidget {
  final VoidCallback onBookSlotTap;
  const MyBookingsScreen({super.key, required this.onBookSlotTap});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  bool showUpcoming = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Title + "+ Book Slot" Yellow Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Bookings',
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'SmashZone Badminton',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                    ),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryYellow,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: widget.onBookSlotTap,
                  child: const Text(
                    '+ Book Slot',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Segmented Tabs: Upcoming (2) / Past History
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showUpcoming = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: showUpcoming ? AppColors.primaryYellow : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          'Upcoming (2)',
                          style: TextStyle(
                            color: showUpcoming ? Colors.black : AppColors.textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showUpcoming = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: !showUpcoming ? AppColors.primaryYellow : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          'Past History',
                          style: TextStyle(
                            color: !showUpcoming ? Colors.black : AppColors.textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            if (showUpcoming) ...[
              // Booking Card 1: Today 7:00 PM
              _buildBookingCard(
                dateTimeText: 'TODAY • 7:00 PM – 8:00 PM',
                isHighlightDate: true,
                badgeText: 'Pay at Counter',
                badgeColor: AppColors.primaryYellow,
                courtTitle: 'Court 1 — Synthetic Pro',
                subInfo: 'Casual Play • Ref #NT-4821',
                price: 'Rs. 1,500',
                cancelNote: 'Free cancel until 5:00 PM',
                actionLabel: 'Cancel Booking',
                isCancelButton: true,
              ),
              const SizedBox(height: 16),

              // Booking Card 2: Wed 25 Nov
              _buildBookingCard(
                dateTimeText: 'WED, 25 NOV • 8:00 PM – 9:00 PM',
                isHighlightDate: false,
                badgeText: 'Paid',
                badgeColor: AppColors.statusGreen,
                courtTitle: 'Court 2 — Wooden Floor',
                subInfo: 'Ranked Match vs Ali Raza',
                price: 'Rs. 1,800',
                cancelNote: 'Free cancel until Wed 6:00 PM',
                actionLabel: 'View Match',
                isCancelButton: false,
              ),
            ] else ...[
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 60),
                  child: Text(
                    'No past bookings yet.',
                    style: TextStyle(color: AppColors.textGrey, fontSize: 14),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard({
    required String dateTimeText,
    required bool isHighlightDate,
    required String badgeText,
    required Color badgeColor,
    required String courtTitle,
    required String subInfo,
    required String price,
    required String cancelNote,
    required String actionLabel,
    required bool isCancelButton,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlightDate
              ? AppColors.primaryYellow.withOpacity(0.4)
              : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateTimeText,
                style: TextStyle(
                  color: isHighlightDate ? AppColors.primaryYellow : AppColors.textGrey,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: badgeColor.withOpacity(0.4)),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            courtTitle,
            style: const TextStyle(
              color: AppColors.textWhite,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  subInfo,
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
                Text(
                  price,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cancelNote,
                style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isCancelButton
                      ? AppColors.statusRed.withOpacity(0.15)
                      : AppColors.border,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isCancelButton
                        ? AppColors.statusRed.withOpacity(0.4)
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: TextStyle(
                    color: isCancelButton ? AppColors.statusRed : AppColors.textWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}