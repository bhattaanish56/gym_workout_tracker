class Exercise {
  final int id;
  final String name;
  final String muscleGroup;
  final String? description;
  final String? equipment;
  final String difficulty;

  Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    this.description,
    this.equipment,
    required this.difficulty,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    String name = 'Exercise ${json['id']}';
    String description = json['description'] ?? '';

    if (json.containsKey('translations') && json['translations'] is List) {
        final translations = json['translations'] as List;
        final english = translations.firstWhere((t) => t['language'] == 2, orElse: () => null);
        if (english != null) {
            name = english['name'] ?? name;
            description = english['description'] ?? description;
        }
    }
    
    return Exercise(
      id: json['id'] as int,
      name: name,
      muscleGroup: 'Unknown',
      description: description,
      equipment: 'Bodyweight',
      difficulty: 'Unknown',
    );
  }
}
