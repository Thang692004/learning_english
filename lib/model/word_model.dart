class WordModel {
  final int? id;
  final String word;
  final String meaning;
  final String type;

  WordModel({
    this.id,
    required this.word,
    required this.meaning,
    required this.type,
  });

  // 🔥 Convert object → Map (để insert DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
      'type': type,
    };
  }

  // 🔥 Convert Map → object (để đọc DB)
  factory WordModel.fromMap(Map<String, dynamic> map) {
    return WordModel(
      id: map['id'],
      word: map['word'],
      meaning: map['meaning'],
      type: map['type'],
    );
  }
}