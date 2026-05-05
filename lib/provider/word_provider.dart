import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/word_model.dart';
import '../service/word_service.dart';

class WordProvider extends ChangeNotifier{
  final WordService service = WordService();

  // Danh sách các từ vựng
  List<WordModel> _words = [];
  List<WordModel> get words => _words;
  String _selectedType = 'Noun';
  String get selectedType => _selectedType;

  bool _isFlipped = false;
  bool get isFlipped => _isFlipped;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;
  void setType(String type) {
    _selectedType = type;
    notifyListeners();
  }

  void resetType() {
    _selectedType = 'Noun';
    notifyListeners();
  }

  void flipCard() {
    _isFlipped = !_isFlipped;
    notifyListeners();
  }

  void nextCard(int length) {
    if (_currentIndex < length - 1) {
      _currentIndex++;
      _isFlipped = false; // ← reset lật khi chuyển card
      notifyListeners();
    }
  }

  void previousCard() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _isFlipped = false; // ← reset lật khi chuyển card
      notifyListeners();
    }
  }

  void resetCard() {
    _currentIndex = 0;
    _isFlipped = false;
    notifyListeners();
  }

  //  Gọi khi app khởi động hoặc cần reload
  Future<void> loadWords() async{
    _words = await service.getWords();
    notifyListeners(); // Thông báo rebuild
  }

  Future<void> addWord(WordModel word) async {
    await service.insertWord(word);
    await loadWords();
  }

  Future<void> deleteWord(int id) async {
    await service.deleteWord(id);
    await loadWords();
  }

  Future<void> updateWord(WordModel word) async {
    await service.updateWord(word);
    await loadWords();
  }

}