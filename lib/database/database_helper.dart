import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Singleton
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Lấy database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('learning_english.db');
    return _database!;
  }

  // Khởi tạo DB
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath(); // đường dẫn hệ thống
    final path = join(dbPath, fileName);     // tạo path file

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Tạo bảng
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE words(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        word TEXT,
        meaning TEXT,
        type TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question TEXT,
        options TEXT,
        correctAnswer TEXT
      )
    ''');
  }
}