import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/word_provider.dart';
import '../model/word_model.dart';

class AddEditWordScreen extends StatefulWidget {
  final int? id;
  const AddEditWordScreen({super.key, this.id});

  @override
  State<AddEditWordScreen> createState() => _AddEditWordScreenState();
}

class _AddEditWordScreenState extends State<AddEditWordScreen> {
  final _wordController = TextEditingController();
  final _meaningController = TextEditingController();

  final List<String> _types = ['Noun', 'Verb', 'Adjective', 'Adverb'];

  @override
 void initState(){
    super.initState();
    final words = context.read<WordProvider>().words;

    Future.microtask(() {
      context.read<WordProvider>().resetType();
    });

    if(widget.id != null) {
      final word = words.firstWhere((w) => w.id == widget.id);

      _wordController.text = word.word;
      _meaningController.text = word.meaning;

      Future.microtask(() {
        context.read<WordProvider>().setType(word.type);
      });
    }
  }

  @override
  void dispose() {
    _wordController.dispose();
    _meaningController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thêm / Sửa từ'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _wordController,
              decoration: const InputDecoration(
                labelText: 'Từ tiếng Anh',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.translate),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _meaningController,
              decoration: const InputDecoration(
                labelText: 'Nghĩa tiếng Việt',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.book),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: context.watch<WordProvider>().selectedType,
              decoration: const InputDecoration(
                labelText: 'Loại từ',
                border: OutlineInputBorder(),
              ),
              items: _types
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (value) {
                context.read<WordProvider>().setType(value!);

              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Lưu'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  final word = WordModel(
                    id: widget.id,
                    word: _wordController.text,
                    meaning: _meaningController.text,
                    type: context.read<WordProvider>().selectedType,
                  );

                  if (widget.id != null){
                    context.read<WordProvider>().updateWord(word);
                  }
                  else context.read<WordProvider>().addWord(word);
                  // TODO: gọi provider.addWord() hoặc provider.updateWord()
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}