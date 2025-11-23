import 'package:flutter/material.dart';
import '../utils/constants.dart';

class EcoFeedScreen extends StatelessWidget {
  const EcoFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy feed data
    final feeds = [
      {
        'user': 'Zaky Maulana',
        'action': 'Menanam 5 pohon di taman kota',
        'time': '2 jam yang lalu',
        'likes': 24,
        'image': true,
      },
      {
        'user': 'Rama Zzain',
        'action': 'Membersihkan pantai bersama komunitas',
        'time': '5 jam yang lalu',
        'likes': 18,
        'image': true,
      },
      {
        'user': 'Agung',
        'action': 'Menggunakan transportasi umum selama seminggu penuh!',
        'time': '1 hari yang lalu',
        'likes': 32,
        'image': false,
      },
      {
        'user': 'Niko',
        'action': 'Berhasil zero waste selama 3 hari',
        'time': '2 hari yang lalu',
        'likes': 15,
        'image': false,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoFeed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_photo_alternate),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fitur upload akan segera hadir!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.paddingSmall),
        itemCount: feeds.length,
        itemBuilder: (context, index) {
          final feed = feeds[index];
          return _buildFeedCard(
            feed['user'] as String,
            feed['action'] as String,
            feed['time'] as String,
            feed['likes'] as int,
            feed['image'] as bool,
          );
        },
      ),
    );
  }

  Widget _buildFeedCard(
    String user,
    String action,
    String time,
    int likes,
    bool hasImage,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: AppConstants.paddingMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User header
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppConstants.primaryGreen,
              child: Text(
                user[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              user,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(time),
          ),
          
          // Action text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              action,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          
          // Image placeholder
          if (hasImage) ...[
            const SizedBox(height: 12),
            Container(
              height: 200,
              color: AppConstants.lightGreen,
              child: const Center(
                child: Icon(
                  Icons.eco,
                  size: 80,
                  color: AppConstants.primaryGreen,
                ),
              ),
            ),
          ],
          
          // Actions (like, comment)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                  label: Text('$likes'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.comment_outlined),
                  label: const Text('Komentar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}