import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/quizz_provider.dart';
import '../model/quizz_model.dart';

class AddQuizScreen extends StatefulWidget {
  final int? id;
  const AddQuizScreen({super.key, this.id});

  @override
  State<AddQuizScreen> createState() => _AddQuizScreenState();
}

class _AddQuizScreenState extends State<AddQuizScreen> {
  final _questionController = TextEditingController();
  final _option1Controller = TextEditingController();
  final _option2Controller = TextEditingController();
  final _option3Controller = TextEditingController();
  final _option4Controller = TextEditingController();
  final _correctAnswerController = TextEditingController();
  bool _isAcceptSave = false;

  @override
  void initState() {
    super.initState();

    // Nếu đang sửa → điền sẵn data cũ vào form
    if (widget.id != null) {
      final quizzes = context.read<QuizProvider>().quizzes;
      final quiz = quizzes.firstWhere((q) => q.id == widget.id);

      _questionController.text = quiz.question;
      _option1Controller.text = quiz.options[0];
      _option2Controller.text = quiz.options[1];
      _option3Controller.text = quiz.options[2];
      _option4Controller.text = quiz.options[3];
      _correctAnswerController.text = quiz.correctAnswer;
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    _option1Controller.dispose();
    _option2Controller.dispose();
    _option3Controller.dispose();
    _option4Controller.dispose();
    _correctAnswerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.id == null ? 'Thêm câu hỏi' : 'Sửa câu hỏi'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Câu hỏi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _questionController,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Nhập câu hỏi...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.help_outline),
              ),
            ),
            const SizedBox(height: 24),

            const Text('Các đáp án',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _option1Controller,
              decoration: const InputDecoration(
                labelText: 'Đáp án A',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_one_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _option2Controller,
              decoration: const InputDecoration(
                labelText: 'Đáp án B',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_two_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _option3Controller,
              decoration: const InputDecoration(
                labelText: 'Đáp án C',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_3_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _option4Controller,
              decoration: const InputDecoration(
                labelText: 'Đáp án D',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.looks_4_outlined),
              ),
            ),
            const SizedBox(height: 24),

            const Text('Đáp án đúng',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _correctAnswerController,
              decoration: const InputDecoration(
                hintText: 'Nhập đáp án đúng...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.check_circle_outline, color: Colors.green),
              ),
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
                  final options = [
                    _option1Controller.text,
                    _option2Controller.text,
                    _option3Controller.text,
                    _option4Controller.text,
                  ];

                  if (_correctAnswerController.text == _option1Controller.text ||
                      _correctAnswerController.text == _option2Controller.text ||
                      _correctAnswerController.text == _option3Controller.text ||
                      _correctAnswerController.text == _option4Controller.text) {
                    _isAcceptSave = true;
                  }

                  // ✅ Thêm đoạn này — kiểm tra trước khi lưu
                  if (!_isAcceptSave) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đáp án đúng phải trùng với 1 trong 4 đáp án!'),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return; // ← dừng lại, không lưu, không pop
                  }

                  final quiz = QuizzModel(
                    id: widget.id,
                    question: _questionController.text,
                    options: options,
                    correctAnswer: _correctAnswerController.text,
                  );

                  if (widget.id != null && _isAcceptSave) {
                    context.read<QuizProvider>().updateQuiz(quiz);
                  }
                  if (widget.id == null && _isAcceptSave) {
                    context.read<QuizProvider>().addQuiz(quiz);
                  }

                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}