import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';
import '../app_config.dart';

class TriviaService {
  static const String _baseUrl = 'https://quizapi.io/api/v1/questions';

  Future<List<Question>> fetchQuestions({int limit = 10}) async {
    final uri = Uri.parse('$_baseUrl?apiKey=$quizApiKey&limit=$limit&multiple_correct_answers=false');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Question.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load questions: ${response.statusCode}');
    }
  }
}
