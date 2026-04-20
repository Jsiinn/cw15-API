import 'dart:convert';

class Question {
  final String question;
  final String correctAnswer;
  final List<String> options;

  Question({
    required this.question,
    required this.correctAnswer,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    List<String> allOptions =
        List<String>.from(json['incorrect_answers'].map((s) => _decodeHtml(s)));
    allOptions.add(_decodeHtml(json['correct_answer']));
    allOptions.shuffle();

    return Question(
      question: _decodeHtml(json['question']),
      correctAnswer: _decodeHtml(json['correct_answer']),
      options: allOptions,
    );
  }

  // Basic HTML entity decoder — covers the most common cases from Open Trivia DB.
  // For full coverage, add the html_unescape package to pubspec.yaml instead.
  static String _decodeHtml(String text) {
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>');
  }
}
