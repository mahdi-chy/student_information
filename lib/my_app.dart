import 'package:flutter/material.dart';
import 'package:student_information/students.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color.fromARGB(255, 255, 248, 221),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        title: "Student Informations",
        home: Students(),
      ),
    );
  }
}
