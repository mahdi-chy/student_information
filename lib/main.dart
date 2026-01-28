import 'package:flutter/material.dart';
import 'package:student_information/my_app.dart';
import 'package:firebase_core/firebase_core.dart';

// Import the generated Firebase options file
import 'package:student_information/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}
