import 'package:flutter/material.dart';
import 'gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientContainer(
          Colors.white,
          Colors.blue,
          Colors.red,
        ),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber = 1;

  void changeDice() {
    setState(() {
      leftDiceNumber = (leftDiceNumber % 6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/dice$leftDiceNumber.png'),
        ElevatedButton(
          onPressed: changeDice,
          child: Text('Бросить кубик'),
        ),
      ],
    );
  }
}