import 'package:flutter/material.dart';
import '../constants/design_system.dart';
import '../core/repositories/service_locator.dart';

// Leaderboard Entry Model
class LeaderboardEntry {
  final String name;
  final int score;
  final int rank;

  LeaderboardEntry({
    required this.name,
    required this.score,
    required this.rank,
  });
}

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  late Future<List<Map<String, dynamic>>> _leaderboardFuture;

  @override
  void initState() {
    super.initState();
    _leaderboardFuture = getTopScores();
  }

  Future<List<Map<String, dynamic>>> getTopScores() async {
    final scores = await scoreRepository.getTopScores(limit: 100);
    return scores
        .asMap()
        .entries
        .map(
          (entry) => {
            'rank': entry.key + 1,
            'name': 'User ${entry.key + 1}',
            'score': entry.value.score,
          },
        )
        .toList();
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return AppDesign.accentGreen; // Gold → Green
      case 2:
        return AppDesign.accentCyan; // Silver → Cyan
      case 3:
        return AppDesign.accentAmber; // Bronze → Amber
      default:
        return AppDesign.accentCyan;
    }
  }

  IconData _getRankIcon(int rank) {
    switch (rank) {
      case 1:
        return Icons.emoji_events;
      case 2:
        return Icons.military_tech;
      case 3:
        return Icons.workspace_premium;
      default:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bgPrimary,
      appBar: AppBar(
        title: const Text('Leaderboard'),
        elevation: 0,
        backgroundColor: AppDesign.bgPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _leaderboardFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: AppDesign.accentAmber,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading leaderboard',
                          style: AppDesign.heading2,
                        ),
                      ],
                    ),
                  );
                }

                final leaderboardData = snapshot.data ?? [];

                if (leaderboardData.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.leaderboard_outlined,
                          size: 48,
                          color: AppDesign.textGrey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No leaderboard data yet',
                          style: AppDesign.heading3.copyWith(
                            color: AppDesign.textGrey,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      // Top 3 Podium Section
                      if (leaderboardData.length >= 3)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 500),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  // 2nd Place
                                  _buildPodiumItem(
                                    leaderboardData[1],
                                    height: 100,
                                  ),
                                  // 1st Place (Tallest)
                                  _buildPodiumItem(
                                    leaderboardData[0],
                                    height: 140,
                                  ),
                                  // 3rd Place
                                  _buildPodiumItem(
                                    leaderboardData[2],
                                    height: 80,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: AppDesign.spacingSm),

                      // Rest of Leaderboard - Table View
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 700),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppDesign.spacingLg,
                              vertical: AppDesign.spacingMd,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Table Header
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppDesign.spacingMd,
                                    vertical: AppDesign.spacingMd,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppDesign.bgSecondary,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(
                                        AppDesign.radiusSm,
                                      ),
                                      topRight: Radius.circular(
                                        AppDesign.radiusSm,
                                      ),
                                    ),
                                    border: Border(
                                      bottom: BorderSide(
                                        color: AppDesign.accentCyan.withOpacity(
                                          0.2,
                                        ),
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 50,
                                        child: Text(
                                          'Rank',
                                          style: AppDesign.label.copyWith(
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          'Player',
                                          style: AppDesign.label.copyWith(
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 80,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            'Score',
                                            style: AppDesign.label.copyWith(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Table Rows
                                ...List.generate(
                                  leaderboardData.length > 3
                                      ? leaderboardData.length - 3
                                      : 0,
                                  (index) {
                                    final entry = leaderboardData[index + 3];
                                    final isLast =
                                        (index + 3) ==
                                        (leaderboardData.length - 1);
                                    return _buildLeaderboardRow(
                                      entry,
                                      isLast: isLast,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: AppDesign.spacingXxl),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPodiumItem(
    Map<String, dynamic> entry, {
    required double height,
  }) {
    final rank = entry['rank'] ?? 0;
    final color = _getRankColor(rank);
    final name = entry['name'] ?? 'Unknown';
    final score = entry['score'] ?? 0;

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Avatar
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: AppDesign.label.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDesign.spacingSm),

          // Name
          SizedBox(
            width: 80,
            child: Text(
              name.split(' ').first,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppDesign.bodySmall.copyWith(
                color: AppDesign.textWhite,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: AppDesign.spacingSm),

          // Score
          Text(
            '$score pts',
            textAlign: TextAlign.center,
            style: AppDesign.bodySmall.copyWith(color: AppDesign.textGrey),
          ),
          const SizedBox(height: AppDesign.spacingSm),

          // Podium
          Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              boxShadow: [...AppDesign.shadowMd],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(_getRankIcon(rank), color: Colors.white, size: 28),
                const SizedBox(height: AppDesign.spacingSm),
                Text(
                  '#$rank',
                  style: AppDesign.heading3.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardRow(
    Map<String, dynamic> entry, {
    required bool isLast,
  }) {
    final rank = entry['rank'] ?? 0;
    final name = entry['name'] ?? 'Unknown';
    final score = entry['score'] ?? 0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppDesign.bgSecondary,
        border: Border(
          bottom: BorderSide(
            color: isLast
                ? Colors.transparent
                : AppDesign.accentCyan.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Rank with medal/star icon
          SizedBox(
            width: 50,
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppDesign.accentCyan.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '#$rank',
                      style: AppDesign.bodySmall.copyWith(
                        color: AppDesign.accentCyan,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Player Name
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppDesign.accentCyan.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                      style: AppDesign.label.copyWith(
                        color: AppDesign.accentCyan,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    name,
                    style: AppDesign.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Score
          SizedBox(
            width: 80,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppDesign.accentCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '$score',
                  style: AppDesign.bodySmall.copyWith(
                    color: AppDesign.accentCyan,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
