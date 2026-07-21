class Profile {
  final String name;
  final String email;
  final int age;
  final String gender;
  final double height;
  final double weight;
  final String fitnessGoal;
  final String activityLevel;
  final String? profileImage;

  Profile({
    required this.name,
    required this.email,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.fitnessGoal,
    required this.activityLevel,
    this.profileImage,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'age': age,
    'gender': gender,
    'height': height,
    'weight': weight,
    'fitnessGoal': fitnessGoal,
    'activityLevel': activityLevel,
    'profileImage': profileImage,
  };

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    name: json['name'] ?? 'User',
    email: json['email'] ?? '',
    age: json['age'] ?? 0,
    gender: json['gender'] ?? 'Not Specified',
    height: (json['height'] ?? 0).toDouble(),
    weight: (json['weight'] ?? 0).toDouble(),
    fitnessGoal: json['fitnessGoal'] ?? '',
    activityLevel: json['activityLevel'] ?? '',
    profileImage: json['profileImage'],
  );

  static Profile empty() => Profile(
    name: 'User',
    email: '',
    age: 0,
    gender: 'Not Specified',
    height: 0,
    weight: 0,
    fitnessGoal: '',
    activityLevel: '',
  );
}
