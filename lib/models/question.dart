class Question {
  final int id;
  final String question;
  final String correctAnswer;
  final List<String> answers;
  final String difficulty;
  final String category;

  Question({
    required this.id,
    required this.question,
    required this.correctAnswer,
    required this.answers,
    required this.difficulty,
    required this.category,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['answers'] ?? [];
    final List<String> allAnswers = raw
        .where((a) => a['answer'] != null)
        .map<String>((a) => (a['answer'] as String).trim())
        .toList();

    String correct = '';
    for (var a in raw) {
      if (a['correct'] == true || a['correct'] == 'true') {
        correct = (a['answer'] as String).trim();
        break;
      }
    }

    allAnswers.shuffle();

    return Question(
      id: json['id'] ?? 0,
      question: json['question'] ?? '',
      correctAnswer: correct,
      answers: allAnswers,
      difficulty: json['difficulty'] ?? 'medium',
      category: json['category'] ?? 'General',
    );
  }
}
