import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ReadingLogApp());
}

class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reading Log',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF3FBF9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF3FBF9),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
