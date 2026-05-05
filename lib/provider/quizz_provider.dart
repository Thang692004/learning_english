import 'package:flutter/material.dart';
import '../model/quizz_model.dart';
import '../service/quizz_service.dart';

class QuizProvider extends ChangeNotifier {
  final QuizService _service = QuizService();

  List<QuizzModel> _quizzes = [];
  List<QuizzModel> get quizzes => _quizzes;

  // 🔥 State quiz
  bool _isStarted = false;
  bool get isStarted => _isStarted;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  Map<int, String> _answers = {};
  Map<int, String> get answers => _answers;

  // ================= DB =================
  Future<void> loadQuizzes() async {
    _quizzes = await _service.getQuizzes();
    notifyListeners();
  }

  Future<void> addQuiz(QuizzModel quiz) async {
    await _service.insertQuiz(quiz);
    await loadQuizzes();
  }

  Future<void> deleteQuiz(int id) async {
    await _service.deleteQuiz(id);
    await loadQuizzes();
  }

  Future<void> updateQuiz(QuizzModel quiz) async {
    await _service.updateQuiz(quiz);
    await loadQuizzes();
  }

  // ================= QUIZ LOGIC =================

  void startQuiz() {
    _isStarted = true;
    _currentIndex = 0;
    _answers.clear();
    notifyListeners();
  }

  void exitQuiz() {
    _isStarted = false;
    notifyListeners();
  }

  void selectAnswer(String answer) {
    _answers[_currentIndex] = answer;
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentIndex < _quizzes.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }

  bool isAnswered(int index) {
    return _answers.containsKey(index);
  }

  int getScore() {
    int score = 0;
    for (int i = 0; i < _quizzes.length; i++) {
      if (_answers[i] == _quizzes[i].correctAnswer) {
        score++;
      }
    }
    return score;
  }
}