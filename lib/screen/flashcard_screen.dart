import 'package:flutter/material.dart';
import '../provider/word_provider.dart';
import 'package:provider/provider.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await context.read<WordProvider>().loadWords();
      context.read<WordProvider>().resetCard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WordProvider>();
    final words = provider.words;
    final isFlipped = provider.isFlipped;
    final currentIndex = provider.currentIndex;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard'),
        centerTitle: true,
      ),
      // ✅ Kiểm tra rỗng trước
      body: words.isEmpty
          ? const Center(
        child: Text(
          'Chưa có từ nào!\nHãy thêm từ mới trước.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${currentIndex + 1} / ${words.length}',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () {
              context.read<WordProvider>().flipCard();
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              height: 220,
              decoration: BoxDecoration(
                color: isFlipped ? Colors.green[100] : Colors.blue[100],
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(blurRadius: 8, color: Colors.black26)
                ],
              ),
              child: Center(
                child: Text(
                  isFlipped
                      ? words[currentIndex].meaning
                      : words[currentIndex].word,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Nhấn vào thẻ để lật',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Trước'),
                onPressed: () {
                  context.read<WordProvider>().previousCard();
                },
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Tiếp'),
                onPressed: () {
                  context.read<WordProvider>().nextCard(words.length);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}