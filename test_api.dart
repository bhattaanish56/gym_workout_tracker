import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final url = 'https://wger.de/api/v2/exerciseinfo/?format=json&language=2&limit=50';
  final response = await http.get(Uri.parse(url));
  print('Status Code: ${response.statusCode}');
  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    final List results = data['results'];
    print('Exercises received: ${results.length}');
    
    // Find an English translation
    for (var exercise in results) {
        if (exercise.containsKey('translations')) {
            final translations = exercise['translations'] as List;
            final english = translations.firstWhere((t) => t['language'] == 2, orElse: () => null);
            if (english != null) {
                print('Found English name for ${exercise['id']}: ${english['name']}');
                return;
            }
        }
    }
    print('No English translation found in results.');
  } else {
    print('Failed: ${response.statusCode}');
  }
}
