import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galaxy Calculator',
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}