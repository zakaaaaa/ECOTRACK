
class UserModel {
  final String id;
  final String name;
  final String email;
  final int points;
  final String badge;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.points = 0,
    this.badge = 'Bronze',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'points': points,
      'badge': badge,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      points: map['points'] ?? 0,
      badge: map['badge'] ?? 'Bronze',
      createdAt: map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now(),
    );
  }

  // Copy with method for updating
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    int? points,
    String? badge,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      points: points ?? this.points,
      badge: badge ?? this.badge,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Get badge based on points
  String getBadgeFromPoints(int points) {
    if (points >= 500) return 'EcoHero';
    if (points >= 300) return 'Gold';
    if (points >= 150) return 'Silver';
    return 'Bronze';
  }
}