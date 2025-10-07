import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/artifact_list.dart';
import 'screens/timeline_page.dart';
import 'screens/profile_page.dart';
import 'screens/quiz_page.dart'; // Import the QuizPage
import 'screens/ar_page.dart'; // Import the new ARPage

void main() {
  runApp(const HistoryApp());
}

class HistoryApp extends StatelessWidget {
  const HistoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'History App',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFF8F0E3),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontFamily: 'Georgia', fontSize: 20, color: Colors.brown),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/artifacts': (context) => ArtifactListPage(),
        '/timeline': (context) => TimelinePage(),
        '/profile': (context) => const ProfilePage(),
        '/quiz': (context) => const QuizPage(),
        '/ar': (context) => ARModelPage(), // Add the ARPage route
      },
    );
  }
}
