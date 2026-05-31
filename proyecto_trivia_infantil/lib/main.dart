import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(MiniQuizKidsApp());
}

class MiniQuizKidsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiniQuiz Kids',
      home: SplashScreen(),
    );
  }
}