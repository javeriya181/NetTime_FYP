import 'package:flutter/material.dart';
import 'app_theme.dart';

class EloRankScreen extends StatelessWidget {
  const EloRankScreen({super.key});

  final List players = const [
    {
      'rank': '#1 Arena',
      'initials': 'ZH',
      'name': 'Zainab Hussain',
      'role': 'All-Rounder',
      'elo': '1,420',
      'wl': '24 - 4',
      'rate': '86%',
      'h2h': '0 Wins — 1 Loss',
      'form': ['W', 'W', 'W', 'L', 'W'],
    },
    {
      'rank': '#2 Arena',
      'initials': 'HK',
      'name': 'Hamza Khan',
      'role': 'Doubles Specialist',
      'elo': '1,365',
      'wl': '20 - 7',
      'rate': '74%',
      'h2h': '2 Wins — 1 Loss',
      'form': ['W', 'L', 'W', 'W', 'W'],
    },
    {
      'rank': '#3 Arena',
      'initials': 'AR',
      'name': 'Ali Raza',
      'role': 'Singles Specialist',
      'elo': '1,310',
      'wl': '18 - 6',
      'rate': '75%',
      'h2h': '1 Win — 2 Losses',
      'form': ['W', 'W', 'L', 'W', 'W'],
    },
    {
      'rank': '#4 Arena',
      'initials': 'MI',
      'name': 'Momin Irfan (You)',
      'role': 'Singles',
      'elo': '1,240',
      'wl': '14 - 6',
      'rate': '70%',
      'h2h': 'Your Profile',
      'form': ['W', 'L', 'W', 'W', 'L'],
    },
  ];

  void _showPublicPlayerSheet(BuildContext context, Map player) {
    final List form = player['form'];
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textGrey.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primaryYellow.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: AppColors.primaryYellow.withOpacity(0.5)),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      player['initials'],
                      style: const TextStyle(
                        color: AppColors.primaryYellow,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              player['name'],
                              style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.primaryYellow.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                player['rank'],
                                style: const TextStyle(
                                  color: AppColors.primaryYellow,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'SmashZone Badminton • ${player['role']}',
                          style: const TextStyle(
                              color: AppColors.textGrey, fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        const Row(
                          children: [
                            Icon(Icons.circle,
                                color: AppColors.statusGreen, size: 8),
                            SizedBox(width: 6),
                            Text(
                              'Available for Ranked Challenges',
                              style: TextStyle(
                                color: AppColors.statusGreen,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _sheetStat('ELO RATING', player['elo'],
                      AppColors.primaryYellow),
                  const SizedBox(width: 10),
                  _sheetStat(
                      'WIN / LOSS', player['wl'], AppColors.textWhite),
                  const SizedBox(width: 10),
                  _sheetStat(
                      'WIN RATE', player['rate'], AppColors.statusGreen),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Ranked Form',
                          style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Last 5 Matches',
                          style: TextStyle(
                              color: AppColors.textGrey, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: form.map((res) {
                        final bool isWin = res == 'W';
                        final Color c = isWin
                            ? AppColors.statusGreen
                            : AppColors.statusRed;
                        return Container(
                          width: 48,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: c.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: c.withOpacity(0.4)),
                          ),
                          child: Text(
                            res,
                            style: TextStyle(
                              color: c,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Head-to-Head vs ${player['name'].split(' ')[0]}',
                    style: const TextStyle(
                        color: AppColors.textGrey, fontSize: 12),
                  ),
                  Text(
                    player['h2h'],
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryYellow,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Ranked challenge sent to ${player['name']}!'),
                        backgroundColor: AppColors.surface,
                      ),
                    );
                  },
                  child: const Text(
                    'Challenge to Ranked Match',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textWhite,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Close Sheet'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _sheetStat(String title, String val, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(title,
                style:
                    const TextStyle(color: AppColors.textGrey, fontSize: 10)),
            const SizedBox(height: 6),
            Text(
              val,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Arena Leaderboard',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'SmashZone Badminton • Tap a player to view stats & challenge',
              style: TextStyle(color: AppColors.textGrey, fontSize: 12),
            ),
            const SizedBox(height: 20),
            ...players.map((p) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GestureDetector(
                  onTap: () => _showPublicPlayerSheet(context, p),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: p['name'].contains('Ali Raza')
                            ? AppColors.primaryYellow.withOpacity(0.5)
                            : AppColors.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.primaryYellow.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            p['initials'],
                            style: const TextStyle(
                              color: AppColors.primaryYellow,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p['name'],
                                style: const TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${p['rank']} • ${p['role']}',
                                style: const TextStyle(
                                    color: AppColors.textGrey, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              p['elo'],
                              style: const TextStyle(
                                color: AppColors.primaryYellow,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'ELO',
                              style: TextStyle(
                                  color: AppColors.textGrey, fontSize: 10),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}