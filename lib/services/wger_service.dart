import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/exercise_model.dart';

class WgerService {
  static const String _baseUrl = 'https://wger.de/api/v2/exerciseinfo/?format=json&language=2&limit=50';

  Future<List<Exercise>> fetchExercises() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];
        return results.map((e) => Exercise.fromJson(e)).toList();
      } else {
        return _getDummyExercises();
      }
    } catch (e) {
      return _getDummyExercises();
    }
  }

  List<Exercise> _getDummyExercises() {
    return [
      Exercise(id: 1, name: 'Push-up (Demo)', muscleGroup: 'Chest', difficulty: 'Beginner', description: 'Classic chest exercise.'),
      Exercise(id: 2, name: 'Pull-up (Demo)', muscleGroup: 'Back', difficulty: 'Intermediate', description: 'Back strength.'),
      Exercise(id: 3, name: 'Squat (Demo)', muscleGroup: 'Legs', difficulty: 'Beginner', description: 'Leg strength.'),
    ];
  }
}
