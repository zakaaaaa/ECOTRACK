import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../models/mission_model.dart';
import '../providers/user_provider.dart';

class MissionScreen extends StatefulWidget {
  const MissionScreen({super.key});

  @override
  State<MissionScreen> createState() => _MissionScreenState();
}

class _MissionScreenState extends State<MissionScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoMission'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppConstants.primaryGreen,
          labelColor: AppConstants.primaryGreen,
          unselectedLabelColor: AppConstants.textLight,
          tabs: const [
            Tab(text: 'Misi Harian'),
            Tab(text: 'Misi Mingguan'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMissionList(MissionModel.getDailyMissions()),
          _buildMissionList(MissionModel.getWeeklyMissions()),
        ],
      ),
    );
  }

  Widget _buildMissionList(List<MissionModel> missions) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: missions.length,
          itemBuilder: (context, index) {
            final mission = missions[index];
            final isCompleted = userProvider.isMissionCompleted(mission.id);
            
            return _buildMissionCard(mission, isCompleted, userProvider);
          },
        );
      },
    );
  }

  Widget _buildMissionCard(
    MissionModel mission,
    bool isCompleted,
    UserProvider userProvider,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: isCompleted ? null : () => _completeMission(mission, userProvider),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Row(
            children: [
              // Checkbox
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isCompleted 
                      ? AppConstants.primaryGreen 
                      : AppConstants.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: isCompleted ? Colors.white : AppConstants.primaryGreen,
                  size: 32,
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Mission Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mission.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                        color: isCompleted ? AppConstants.textLight : AppConstants.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      mission.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppConstants.textLight,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.stars,
                          size: 16,
                          color: AppConstants.warningYellow,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${mission.points} poin',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppConstants.warningYellow,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _completeMission(MissionModel mission, UserProvider userProvider) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Selesaikan Misi?'),
        content: Text('Apakah Anda sudah menyelesaikan misi "${mission.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Belum'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sudah Selesai'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await userProvider.completeMission(mission);
      
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selamat! Anda mendapat ${mission.points} poin!'),
          backgroundColor: AppConstants.primaryGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}