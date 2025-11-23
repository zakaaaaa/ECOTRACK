class VehicleModel {
  final String id;
  final String type;
  final String fuelType;
  final double fuelConsumption;
  final double weeklyDistance;
  final double weeklyCO2;

  VehicleModel({
    required this.id,
    required this.type,
    required this.fuelType,
    required this.fuelConsumption,
    required this.weeklyDistance,
    required this.weeklyCO2,
  });

  // Calculate CO₂ emissions
  static double calculateCO2({
    required String fuelType,
    required double fuelConsumption,
    required double weeklyDistance,
  }) {
    double emissionFactor = 0.0;
    
    switch (fuelType.toLowerCase()) {
      case 'gasoline':
      case 'bensin':
        emissionFactor = 2.31;
        break;
      case 'diesel':
      case 'solar':
        emissionFactor = 2.68;
        break;
      case 'electric':
      case 'listrik':
        emissionFactor = 0.0;
        break;
    }
    
    double fuelUsed = weeklyDistance * (fuelConsumption / 100);
    return fuelUsed * emissionFactor;
  }

  // Get tree equivalence
  double getTreeEquivalence() {
    return weeklyCO2 / 0.42;
  }

  // Get fuel type from vehicle type
  static String getFuelTypeFromVehicleType(String vehicleType) {
    if (vehicleType.contains('Bensin')) return 'gasoline';
    if (vehicleType.contains('Diesel')) return 'diesel';
    if (vehicleType.contains('Listrik')) return 'electric';
    return 'gasoline';
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'fuelType': fuelType,
      'fuelConsumption': fuelConsumption,
      'weeklyDistance': weeklyDistance,
      'weeklyCO2': weeklyCO2,
    };
  }

  // Create from Map
  factory VehicleModel.fromMap(Map<String, dynamic> map) {
    return VehicleModel(
      id: map['id'] ?? '',
      type: map['type'] ?? '',
      fuelType: map['fuelType'] ?? '',
      fuelConsumption: (map['fuelConsumption'] ?? 0.0).toDouble(),
      weeklyDistance: (map['weeklyDistance'] ?? 0.0).toDouble(),
      weeklyCO2: (map['weeklyCO2'] ?? 0.0).toDouble(),
    );
  }

  // Copy with method
  VehicleModel copyWith({
    String? id,
    String? type,
    String? fuelType,
    double? fuelConsumption,
    double? weeklyDistance,
    double? weeklyCO2,
  }) {
    return VehicleModel(
      id: id ?? this.id,
      type: type ?? this.type,
      fuelType: fuelType ?? this.fuelType,
      fuelConsumption: fuelConsumption ?? this.fuelConsumption,
      weeklyDistance: weeklyDistance ?? this.weeklyDistance,
      weeklyCO2: weeklyCO2 ?? this.weeklyCO2,
    );
  }
}