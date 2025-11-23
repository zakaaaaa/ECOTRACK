import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';
import '../models/vehicle_model.dart';
import '../models/mission_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _currentUser;
  VehicleModel? _currentVehicle;
  List<MissionModel> _completedMissions = [];
  int _weeklyPlasticCount = 0;

  UserModel? get currentUser => _currentUser;
  VehicleModel? get currentVehicle => _currentVehicle;
  List<MissionModel> get completedMissions => _completedMissions;
  int get weeklyPlasticCount => _weeklyPlasticCount;

  // Initialize user data from SharedPreferences
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load user
    final userData = prefs.getString('user');
    if (userData != null) {
      _currentUser = UserModel.fromMap(json.decode(userData));
    }
    
    // Load vehicle
    final vehicleData = prefs.getString('vehicle');
    if (vehicleData != null) {
      _currentVehicle = VehicleModel.fromMap(json.decode(vehicleData));
    }
    
    // Load completed missions
    final missionsData = prefs.getStringList('completedMissions') ?? [];
    _completedMissions = missionsData
        .map((m) => MissionModel.fromMap(json.decode(m)))
        .toList();
    
    // Load plastic count
    _weeklyPlasticCount = prefs.getInt('weeklyPlasticCount') ?? 0;
    
    notifyListeners();
  }

  // Save user data
  Future<void> saveUserData() async {
    final prefs = await SharedPreferences.getInstance();
    
    if (_currentUser != null) {
      await prefs.setString('user', json.encode(_currentUser!.toMap()));
    }
    
    if (_currentVehicle != null) {
      await prefs.setString('vehicle', json.encode(_currentVehicle!.toMap()));
    }
    
    final missionsJson = _completedMissions
        .map((m) => json.encode(m.toMap()))
        .toList();
    await prefs.setStringList('completedMissions', missionsJson);
    
    await prefs.setInt('weeklyPlasticCount', _weeklyPlasticCount);
  }

  // Set current user (login/register)
  Future<void> setUser(UserModel user) async {
    _currentUser = user;
    await saveUserData();
    notifyListeners();
  }

  // Update vehicle data
  Future<void> updateVehicle(VehicleModel vehicle) async {
    _currentVehicle = vehicle;
    await saveUserData();
    notifyListeners();
  }

  // Complete mission
  Future<void> completeMission(MissionModel mission) async {
    if (_currentUser == null) return;
    
    // Mark mission as completed
    final completedMission = mission.copyWith(
      isCompleted: true,
      completedAt: DateTime.now(),
    );
    
    _completedMissions.add(completedMission);
    
    // Add points
    final newPoints = _currentUser!.points + mission.points;
    final newBadge = _currentUser!.getBadgeFromPoints(newPoints);
    
    _currentUser = _currentUser!.copyWith(
      points: newPoints,
      badge: newBadge,
    );
    
    await saveUserData();
    notifyListeners();
  }

  // Update plastic count
  Future<void> updatePlasticCount(int count) async {
    _weeklyPlasticCount = count;
    await saveUserData();
    notifyListeners();
  }

  // Add points manually
  Future<void> addPoints(int points) async {
    if (_currentUser == null) return;
    
    final newPoints = _currentUser!.points + points;
    final newBadge = _currentUser!.getBadgeFromPoints(newPoints);
    
    _currentUser = _currentUser!.copyWith(
      points: newPoints,
      badge: newBadge,
    );
    
    await saveUserData();
    notifyListeners();
  }

  // Reset weekly data (call this at the start of each week)
  Future<void> resetWeeklyData() async {
    _weeklyPlasticCount = 0;
    _completedMissions.clear();
    await saveUserData();
    notifyListeners();
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _currentUser = null;
    _currentVehicle = null;
    _completedMissions.clear();
    _weeklyPlasticCount = 0;
    notifyListeners();
  }

  // Check if mission is completed
  bool isMissionCompleted(String missionId) {
    return _completedMissions.any((m) => m.id == missionId);
  }
}