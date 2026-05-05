import 'package:flutter/material.dart';
import 'package:provider/provider.dart';          // ← thêm
import 'add_edit_word_screen.dart';
import '../provider/word_provider.dart';
class WordListScreen extends StatefulWidget {
  const WordListScreen({super.key});

  @override
  State<WordListScreen> createState() => _WordListScreenState();
}

class _WordListScreenState extends State<WordListScreen> {

  @override
  void initState() {
    super.initState();
    // Gọi load data khi screen khởi động
    Future.microtask(() =>
        context.read<WordProvider>().loadWords()
    );
  }

  @override
  Widget build(BuildContext context) {
    final words = context.watch<WordProvider>().words;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách từ'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: words.length, // TODO: thay bằng words.length từ provider
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final word = words[index];
          return ListTile(
            leading:  CircleAvatar(child: Text(word.type[0])), // TODO: type
            title:  Text(word.word),                    // TODO: word
            subtitle:  Text(word.meaning),              // TODO: meaning
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () {
                    // TODO: navigate sang AddEditWordScreen truyền word vào
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => AddEditWordScreen(id: word.id)),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                   context.read<WordProvider>().deleteWord(word.id!); // TODO: gọi provider.deleteWord(id)
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(context,
          MaterialPageRoute(builder: (_) => AddEditWordScreen()),
          );
        },
      ),
    );
  }
}