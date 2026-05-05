class QuizzModel {
  final int? id;
  final String question;
  final List<String> options;
  final String correctAnswer;

  QuizzModel({
    this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });

  // Nếu muốn lưu DB (optional)
  Map<String, dynamic> toMap() {
    return {
      'id' : id,
      'question': question,
      'options': options.join('|'), // convert List → String
      'correctAnswer': correctAnswer,
    };
  }

  factory QuizzModel.fromMap(Map<String, dynamic> map) {
    return QuizzModel(
      id : map['id'],
      question: map['question'],
      options: (map['options'] as String).split('|'),
      correctAnswer: map['correctAnswer'],
    );
  }
}