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
    return Exercise(
      id: json['id'],
      name: json['name'],
      muscleGroup: (json['category'] != null) ? json['category']['name'] : 'Unknown',
      description: json['description'],
      equipment: (json['equipment'] != null && json['equipment'].isNotEmpty) 
          ? json['equipment'][0]['name'] : 'Bodyweight',
      difficulty: 'Unknown',
    );
  }
}
