import 'package:flutter/material.dart';
import '../utils/constants.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy leaderboard data
    final leaderboard = [
      {'name': 'Zaka Kurnia', 'points': 850, 'badge': 'EcoHero'},
      {'name': 'Zaky Maulana', 'points': 720, 'badge': 'Gold'},
      {'name': 'Rizky Agung', 'points': 680, 'badge': 'Gold'},
      {'name': 'Dewi Lestari', 'points': 520, 'badge': 'Gold'},
      {'name': 'Rudi Hartono', 'points': 420, 'badge': 'Silver'},
      {'name': 'Maya Putri', 'points': 380, 'badge': 'Silver'},
      {'name': 'Andi Wijaya', 'points': 310, 'badge': 'Silver'},
      {'name': 'Linda Sari', 'points': 250, 'badge': 'Silver'},
      {'name': 'Hadi Kusuma', 'points': 180, 'badge': 'Silver'},
      {'name': 'Rina Wati', 'points': 120, 'badge': 'Bronze'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
      ),
      body: Column(
        children: [
          // Top 3 Podium
          _buildPodium(leaderboard.take(3).toList()),
          
          // Rest of the list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              itemCount: leaderboard.length - 3,
              itemBuilder: (context, index) {
                final rank = index + 4;
                final user = leaderboard[index + 3];
                return _buildLeaderboardItem(
                  rank,
                  user['name'] as String,
                  user['points'] as int,
                  user['badge'] as String,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodium(List<Map<String, dynamic>> top3) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      color: AppConstants.lightGreen,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd Place
          _buildPodiumItem(2, top3[1], 100),
          const SizedBox(width: 16),
          // 1st Place
          _buildPodiumItem(1, top3[0], 130),
          const SizedBox(width: 16),
          // 3rd Place
          _buildPodiumItem(3, top3[2], 80),
        ],
      ),
    );
  }

  Widget _buildPodiumItem(int rank, Map<String, dynamic> user, double height) {
    final colors = {
      1: AppConstants.warningYellow,
      2: Colors.grey.shade400,
      3: Colors.brown.shade300,
    };

    return Column(
      children: [
        // Avatar with rank
        Stack(
          children: [
            CircleAvatar(
              radius: rank == 1 ? 40 : 32,
              backgroundColor: colors[rank],
              child: Text(
                user['name'].toString().split(' ')[0][0],
                style: TextStyle(
                  fontSize: rank == 1 ? 32 : 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: colors[rank],
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  '$rank',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          user['name'].toString().split(' ')[0],
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '${user['points']} pts',
          style: TextStyle(
            fontSize: 12,
            color: colors[rank],
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        // Podium
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(
            color: colors[rank],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          child: Center(
            child: Icon(
              Icons.emoji_events,
              color: Colors.white,
              size: rank == 1 ? 40 : 32,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(int rank, String name, int points, String badge) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppConstants.primaryGreen.withOpacity(0.1),
          child: Text(
            '$rank',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppConstants.primaryGreen,
            ),
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(badge),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.stars, color: AppConstants.warningYellow, size: 20),
            const SizedBox(width: 4),
            Text(
              '$points',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}