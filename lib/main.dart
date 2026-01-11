import 'package:flutter/material.dart';
import 'package:bmi/pages/input_page.dart';

// Entry point: run MyApp
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color.fromARGB(255, 31, 82, 190),
        scaffoldBackgroundColor: const Color.fromARGB(255, 43, 139, 202),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 11, 26, 99),
          centerTitle: true,
          elevation: 0.0,
        ),
      ),
      home: InputPage(),
    );
  }
}
