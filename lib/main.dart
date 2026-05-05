import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/word_provider.dart';
import 'provider/quizz_provider.dart';
import 'screen/home_screen.dart';

void main(){
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WordProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learning English',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

