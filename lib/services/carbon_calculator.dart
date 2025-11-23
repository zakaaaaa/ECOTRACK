

class CarbonCalculator {
  // Emission factors (kg CO₂ per liter)
  static const double emissionFactorGasoline = 2.31;
  static const double emissionFactorDiesel = 2.68;
  static const double emissionFactorElectric = 0.0;

  // Tree absorption rate (kg CO₂ per week)
  static const double co2PerTreePerWeek = 0.42;

  /// Calculate CO₂ emissions from vehicle
  /// 
  /// Formula: CO₂ (kg) = Distance (km) × (Fuel Consumption (L/100km) / 100) × Emission Factor
  static double calculateCO2({
    required String fuelType,
    required double fuelConsumption,
    required double distance,
  }) {
    double emissionFactor = _getEmissionFactor(fuelType);
    
    // Calculate fuel used
    double fuelUsed = distance * (fuelConsumption / 100);
    
    // Calculate CO₂
    double co2 = fuelUsed * emissionFactor;
    
    return double.parse(co2.toStringAsFixed(2));
  }

  /// Get emission factor based on fuel type
  static double _getEmissionFactor(String fuelType) {
    switch (fuelType.toLowerCase()) {
      case 'gasoline':
      case 'bensin':
        return emissionFactorGasoline;
      case 'diesel':
      case 'solar':
        return emissionFactorDiesel;
      case 'electric':
      case 'listrik':
        return emissionFactorElectric;
      default:
        return emissionFactorGasoline;
    }
  }

  /// Calculate tree equivalence
  static double calculateTreeEquivalence(double co2InKg) {
    if (co2InKg == 0) return 0;
    return double.parse((co2InKg / co2PerTreePerWeek).toStringAsFixed(1));
  }

  /// Get environmental impact message
  static String getImpactMessage(double co2InKg) {
    if (co2InKg == 0) {
      return 'Luar biasa! Tidak ada emisi CO₂!';
    } else if (co2InKg < 20) {
      return 'Bagus! Emisi CO₂ kamu rendah minggu ini.';
    } else if (co2InKg < 50) {
      return 'Cukup baik! Mari kita kurangi lagi minggu depan.';
    } else if (co2InKg < 100) {
      return 'Emisi cukup tinggi. Coba gunakan transportasi umum lebih sering!';
    } else {
      return 'Emisi sangat tinggi! Mari beralih ke transportasi ramah lingkungan.';
    }
  }

  /// Calculate monthly CO₂ from weekly data
  static double calculateMonthlyCO2(double weeklyCO2) {
    return double.parse((weeklyCO2 * 4.33).toStringAsFixed(2));
  }

  /// Calculate yearly CO₂ from weekly data
  static double calculateYearlyCO2(double weeklyCO2) {
    return double.parse((weeklyCO2 * 52).toStringAsFixed(2));
  }

  /// Get CO₂ reduction tips
  static List<String> getReductionTips(double co2InKg) {
    List<String> tips = [];
    
    if (co2InKg > 50) {
      tips.add('Gunakan transportasi umum 2-3 kali seminggu');
      tips.add('Carpooling dengan teman atau keluarga');
      tips.add('Pertimbangkan bersepeda untuk jarak dekat');
    } else if (co2InKg > 20) {
      tips.add('Gabungkan perjalanan untuk mengurangi jarak tempuh');
      tips.add('Periksa tekanan ban untuk efisiensi bahan bakar');
      tips.add('Matikan mesin saat parkir lebih dari 1 menit');
    } else {
      tips.add('Terus pertahankan kebiasaan baik ini!');
      tips.add('Ajak teman untuk lebih peduli lingkungan');
      tips.add('Bagikan tips kamu di EcoFeed');
    }
    
    return tips;
  }
}