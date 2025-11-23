import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final user = userProvider.currentUser;
          
          if (user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              children: [
                // Profile Header
                CircleAvatar(
                  radius: 60,
                  backgroundColor: AppConstants.primaryGreen,
                  child: Text(
                    user.name[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                Text(
                  user.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                
                const SizedBox(height: 4),
                
                Text(
                  user.email,
                  style: const TextStyle(
                    color: AppConstants.textLight,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Stats Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Total Poin',
                        user.points.toString(),
                        Icons.stars,
                        AppConstants.warningYellow,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Badge',
                        user.badge,
                        Icons.emoji_events,
                        AppConstants.primaryGreen,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Misi Selesai',
                        userProvider.completedMissions.length.toString(),
                        Icons.task_alt,
                        AppConstants.accentBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Plastik Dikurangi',
                        '${userProvider.weeklyPlasticCount} item',
                        Icons.delete_outline,
                        AppConstants.errorRed,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Badge Progress
                _buildBadgeProgress(user.points),
                
                const SizedBox(height: 24),
                
                // Menu Items
                _buildMenuItem(
                  Icons.settings,
                  'Pengaturan',
                  () {},
                ),
                _buildMenuItem(
                  Icons.help_outline,
                  'Bantuan',
                  () {},
                ),
                _buildMenuItem(
                  Icons.info_outline,
                  'Tentang EcoTrack',
                  () {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppConstants.textLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadgeProgress(int points) {
    final nextBadge = points < 150 ? 'Silver' 
        : points < 300 ? 'Gold' 
        : points < 500 ? 'EcoHero' 
        : 'EcoHero Max';
    
    final targetPoints = points < 150 ? 150 
        : points < 300 ? 300 
        : points < 500 ? 500 
        : 500;
    
    final progress = points >= 500 ? 1.0 : points / targetPoints;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Progress Badge',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: AppConstants.lightGreen,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppConstants.primaryGreen,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Text(
              points >= 500
                  ? 'Anda sudah mencapai level tertinggi!'
                  : '$points / $targetPoints poin untuk $nextBadge',
              style: const TextStyle(
                fontSize: 12,
                color: AppConstants.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppConstants.primaryGreen),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorRed,
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      await Provider.of<UserProvider>(context, listen: false).logout();
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }
}