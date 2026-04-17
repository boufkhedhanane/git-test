// ignore_for_file: sort_child_properties_last

import 'package:app_test/firebase_options.dart';
import 'package:app_test/pages/auth.dart';
import 'package:app_test/pages/login.dart';
import 'package:app_test/pages/signup.dart';
import 'package:app_test/pages/welcome.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const LoginForm());
  }
}
