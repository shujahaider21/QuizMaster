class QuestionModel {
  String question;
  String correctAnswer;
  List<String> incorrectAnswers;
  List<String> allAnswers;
  String category;
  String difficulty;

  QuestionModel({
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
    required this.allAnswers,
    required this.category,
    required this.difficulty,
  });

  factory QuestionModel.fromApi(Map<String, dynamic> api) {
    final correct = api['correct_answer'] as String;
    final List<dynamic> inc = api['incorrect_answers'] as List<dynamic>;
    final all = [...inc.cast<String>(), correct]..shuffle();
    return QuestionModel(
      question: api['question'] as String,
      correctAnswer: correct,
      incorrectAnswers: inc.cast<String>(),
      allAnswers: all,
      category: api['category'] ?? '',
      difficulty: api['difficulty'] ?? 'easy',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'correctAnswer': correctAnswer,
      'incorrectAnswers': incorrectAnswers,
      'allAnswers': allAnswers,
      'category': category,
      'difficulty': difficulty,
    };
  }

  factory QuestionModel.fromMap(Map<String, dynamic> m) => QuestionModel(
    question: m['question'] ?? '',
    correctAnswer: m['correctAnswer'] ?? '',
    incorrectAnswers: (m['incorrectAnswers'] as List).cast<String>(),
    allAnswers: (m['allAnswers'] as List).cast<String>(),
    category: m['category'] ?? '',
    difficulty: m['difficulty'] ?? 'easy',
  );
}
