import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/quizz_provider.dart';
import '../model/quizz_model.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizProvider>(
      builder: (context, provider, child) {
        final quizzes = provider.quizzes;

        if (!provider.isStarted) {
          return _buildList(context, provider, quizzes);
        } else {
          return _buildPlay(context, provider, quizzes);
        }
      },
    );
  }

  // ================= LIST =================
  Widget _buildList(BuildContext context, QuizProvider provider, List<QuizzModel> quizzes) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: quizzes.isEmpty
          ? const Center(child: Text('Chưa có câu hỏi'))
          : ListView.builder(
        itemCount: quizzes.length,
        itemBuilder: (_, index) {
          final q = quizzes[index];
          return ListTile(
            title: Text(q.question),
            subtitle: Text('Đáp án: ${q.correctAnswer}'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: provider.startQuiz,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }

  // ================= PLAY =================
  Widget _buildPlay(BuildContext context, QuizProvider provider, List<QuizzModel> quizzes) {
    final quiz = quizzes[provider.currentIndex];
    final isLast = provider.currentIndex == quizzes.length - 1;
    final isAnswered = provider.isAnswered(provider.currentIndex);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Làm bài'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: provider.exitQuiz,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (provider.currentIndex + 1) / quizzes.length,
            ),
            const SizedBox(height: 20),

            Text(quiz.question, style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 20),

            // OPTIONS
            ...quiz.options.map((option) {
              final isSelected =
                  provider.answers[provider.currentIndex] == option;

              return GestureDetector(
                onTap: () => provider.selectAnswer(option),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue[100] : Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(option),
                ),
              );
            }),

            const Spacer(),

            // BACK + NEXT
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: provider.currentIndex > 0
                      ? provider.previousQuestion
                      : null,
                  icon: const Icon(Icons.arrow_back),
                ),
                IconButton(
                  onPressed: provider.currentIndex < quizzes.length - 1
                      ? provider.nextQuestion
                      : null,
                  icon: const Icon(Icons.arrow_forward),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // SUBMIT
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (!isAnswered) return;

                  if (isLast) {
                    final score = provider.getScore();

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Kết quả'),
                        content: Text('$score / ${quizzes.length}'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              provider.exitQuiz();
                            },
                            child: const Text('OK'),
                          )
                        ],
                      ),
                    );
                  } else {
                    provider.nextQuestion();
                  }
                },
                child: Text(isLast ? 'Submit' : 'Next'),
              ),
            )
          ],
        ),
      ),
    );
  }
}