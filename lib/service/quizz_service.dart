import '../database/database_helper.dart';
import '../model/quizz_model.dart';

class QuizService {
  // 🔹 GET ALL QUIZ
  Future<List<QuizzModel>> getQuizzes() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('quiz'); // tên bảng quiz
    print('DB DATA: $result'); // 🔥 debug
    return result.map((e) => QuizzModel.fromMap(e)).toList();

  }

  // 🔹 INSERT QUIZ
  Future<void> insertQuiz(QuizzModel quiz) async {
    final db = await DatabaseHelper.instance.database;

    await db.insert(
      'quiz',
      quiz.toMap(), // options đã được convert thành String
    );
  }

  // 🔹 DELETE QUIZ
  Future<void> deleteQuiz(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete(
      'quiz',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // 🔹 UPDATE QUIZ
  Future<void> updateQuiz(QuizzModel quiz) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'quiz',
      quiz.toMap(),
      where: 'id = ?',
      whereArgs: [quiz.id],
    );
  }
}