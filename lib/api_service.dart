import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../question.dart';

class ApiService {
  static const String _baseUrl = 'https://opentdb.com/api.php';

  /// Fetches [amount] trivia questions from the Open Trivia Database.
  ///
  /// Defaults: category 9 (General Knowledge), easy difficulty, multiple-choice.
  /// Throws an [Exception] if the network request fails or the API returns an error.
  Future<List<Question>> fetchQuestions({
    int amount = 10,
    int category = 9,
    String difficulty = 'easy',
    String type = 'multiple',
  }) async {
    final uri = Uri.parse(
      '$_baseUrl?amount=$amount&category=$category&difficulty=$difficulty&type=$type',
    );

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception('HTTP error: ${response.statusCode}');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      // response_code 0 = success; anything else is an API-level error
      if (data['response_code'] != 0) {
        throw Exception('Open Trivia DB error code: ${data["response_code"]}');
      }

      final results = data['results'] as List<dynamic>;
      return results
          .map((item) => Question.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch questions: $e');
    }
  }
}
