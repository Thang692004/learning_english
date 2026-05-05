import 'package:flutter/material.dart';
import 'word_list_screen.dart';
import 'add_edit_word_screen.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';
import 'add_edit_quiz_screen.dart'; // ← thêm

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning English'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '📚 Chọn chức năng',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            _buildButton(
              context,
              icon: Icons.list,
              label: 'Danh sách từ',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WordListScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _buildButton(
              context,
              icon: Icons.add_circle_outline,
              label: 'Thêm từ mới',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddEditWordScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _buildButton(
              context,
              icon: Icons.style,
              label: 'Flashcard',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FlashcardScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _buildButton(
              context,
              icon: Icons.quiz,
              label: 'Quiz',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              ),
            ),
            const SizedBox(height: 16), // ← thêm
            _buildButton(               // ← thêm
              context,
              icon: Icons.add_box_outlined,
              label: 'Thêm câu hỏi Quiz',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddQuizScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context,
      {required IconData icon,
        required String label,
        required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontSize: 16),
        ),
        onPressed: onTap,
      ),
    );
  }
}