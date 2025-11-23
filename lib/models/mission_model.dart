class MissionModel {
  final String id;
  final String title;
  final String description;
  final int points;
  final String category;
  final bool isCompleted;
  final DateTime? completedAt;

  MissionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.points,
    required this.category,
    this.isCompleted = false,
    this.completedAt,
  });

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'points': points,
      'category': category,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  // Create from Map
  factory MissionModel.fromMap(Map<String, dynamic> map) {
    return MissionModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      points: map['points'] ?? 0,
      category: map['category'] ?? 'daily',
      isCompleted: map['isCompleted'] ?? false,
      completedAt: map['completedAt'] != null
          ? DateTime.parse(map['completedAt'])
          : null,
    );
  }

  // Copy with method
  MissionModel copyWith({
    String? id,
    String? title,
    String? description,
    int? points,
    String? category,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return MissionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  // Sample daily missions
  static List<MissionModel> getDailyMissions() {
    return [
      MissionModel(
        id: 'd1',
        title: 'Tidak Gunakan Plastik Sekali Pakai',
        description: 'Hindari penggunaan kantong plastik atau botol plastik hari ini',
        points: 10,
        category: 'daily',
      ),
      MissionModel(
        id: 'd2',
        title: 'Gunakan Transportasi Umum',
        description: 'Gunakan bus, kereta, atau carpooling hari ini',
        points: 15,
        category: 'daily',
      ),
      MissionModel(
        id: 'd3',
        title: 'Matikan Lampu Tidak Terpakai',
        description: 'Hemat energi dengan mematikan lampu di ruangan kosong',
        points: 5,
        category: 'daily',
      ),
      MissionModel(
        id: 'd4',
        title: 'Bawa Botol Minum Sendiri',
        description: 'Gunakan botol minum reusable sepanjang hari',
        points: 10,
        category: 'daily',
      ),
    ];
  }

  // Sample weekly missions
  static List<MissionModel> getWeeklyMissions() {
    return [
      MissionModel(
        id: 'w1',
        title: 'Tanam 1 Pohon',
        description: 'Tanam pohon di halaman atau ikut program penghijauan',
        points: 50,
        category: 'weekly',
      ),
      MissionModel(
        id: 'w2',
        title: 'Bersihkan Lingkungan',
        description: 'Ikut kegiatan bersih-bersih pantai atau taman',
        points: 40,
        category: 'weekly',
      ),
      MissionModel(
        id: 'w3',
        title: 'Zero Waste Week',
        description: 'Kurangi sampah plastik hingga 90% minggu ini',
        points: 60,
        category: 'weekly',
      ),
    ];
  }
}