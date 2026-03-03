import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorChangerScreen(),
    );
  }
}

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});
@override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
Color _backgroundColor = Colors.white;
  String _currentColorName = "White";
void _changeColor(Color color, String name) {
    setState(() {
      _backgroundColor = color;
      _currentColorName = name;
    });
  }
void _setRandomColor() {
    final random = Random();
    setState(() {
      _backgroundColor = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
      _currentColorName = "Random Color";
    });
  }
  void _resetColor() {
    setState(() {
      _backgroundColor = Colors.white;
      _currentColorName = "White";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text("Color Changer App"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

           
  Text(
        "Current Color: $_currentColorName",
          style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

    ElevatedButton(
              onPressed: () => _changeColor(Colors.red, "Red"),
              child: const Text("Red"),
            ),

            ElevatedButton(
              onPressed: () => _changeColor(Colors.green, "Green"),
              child: const Text("Green"),
            ),

            ElevatedButton(
              onPressed: () => _changeColor(Colors.blue, "Blue"),
              child: const Text("Blue"),
            ),

            const SizedBox(height: 25),
ElevatedButton(
              onPressed: _setRandomColor,
              child: const Text("Random Color"),
            ),

   ElevatedButton(
              onPressed: _resetColor,
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}