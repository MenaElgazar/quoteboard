import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const QuoteBoardApp());
}

class QuoteBoardApp extends StatelessWidget {
  const QuoteBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quote Board',
      debugShowCheckedModeBanner: false,

    
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Indigo
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),

      

      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}