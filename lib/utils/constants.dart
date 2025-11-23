import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'EcoTrack';
  static const String appVersion = '1.0.0';
  
  // Colors - Tema Hijau & Biru
  static const Color primaryGreen = Color(0xFF2ECC71);
  static const Color darkGreen = Color(0xFF27AE60);
  static const Color lightGreen = Color(0xFFE8F8F5);
  static const Color accentBlue = Color(0xFF3498DB);
  static const Color lightBlue = Color(0xFFEBF5FB);
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color textDark = Color(0xFF2C3E50);
  static const Color textLight = Color(0xFF7F8C8D);
  static const Color errorRed = Color(0xFFE74C3C);
  static const Color warningYellow = Color(0xFFF39C12);
  
  // Emission Factors (kg CO₂ per liter)
  static const double emissionFactorGasoline = 2.31;
  static const double emissionFactorDiesel = 2.68;
  static const double emissionFactorElectric = 0.0;
  
  // Points System
  static const int pointsPerMission = 10;
  static const int pointsForBronze = 50;
  static const int pointsForSilver = 150;
  static const int pointsForGold = 300;
  static const int pointsForEcoHero = 500;
  
  // Badge Levels
  static const String badgeBronze = 'Bronze';
  static const String badgeSilver = 'Silver';
  static const String badgeGold = 'Gold';
  static const String badgeEcoHero = 'EcoHero';
  
  // Vehicle Types
  static const String vehicleCarGasoline = 'Mobil Bensin';
  static const String vehicleCarDiesel = 'Mobil Diesel';
  static const String vehicleMotorcycleGasoline = 'Motor Bensin';
  static const String vehicleElectric = 'Kendaraan Listrik';
  
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;
  
  // Icon Sizes
  static const double iconSmall = 20.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;
  
  // Motivational Messages
  static const List<String> motivationalMessages = [
    'Hebat! Terus jaga lingkungan!',
    'Setiap langkah kecil sangat berarti!',
    'Kamu adalah EcoHero!',
    'Bumi berterima kasih padamu!',
    'Mari kurangi jejak karbon bersama!',
  ];
  
  // Tree Equivalence
  static const double co2PerTreePerWeek = 0.42;
  
  // Default Values
  static const double defaultFuelConsumption = 10.0;
  static const double defaultDistance = 100.0;
}