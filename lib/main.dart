import 'package:flutter/material.dart';
import 'student_page.dart';

void main() {
  runApp(const HushTechApp());
}

class HushTechApp extends StatelessWidget {
  const HushTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HushTech',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const StudentPage(),
    );
  }
}
