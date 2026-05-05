import '../database/database_helper.dart';
import '../model/word_model.dart';

class WordService {
  //get
  Future<List<WordModel>> getWords() async{
    final db = await DatabaseHelper.instance.database;

    final result =  await db.query('words');
    return result.map((e) => WordModel.fromMap(e)).toList();
  }

  Future<void> insertWord(WordModel word) async {
    final db = await DatabaseHelper.instance.database;

    await db.insert(
      'words',
      word.toMap(),
    );
  }

  // delete
  Future<void> deleteWord(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete(
      'words',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  //Update
  Future<void> updateWord(WordModel word) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'words',
      word.toMap(),
      where: 'id = ?',
      whereArgs: [word.id],
    );
  }
}