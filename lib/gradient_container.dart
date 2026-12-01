import 'package:flutter/material.dart';
import 'main.dart'; 

class GradientContainer extends StatefulWidget { 
  const GradientContainer({super.key});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  var activeDiceImage = 'assets/images/dice-1.png'; 

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.blue, Colors.red],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, 
          children: [
            // 3. Используем переменную в Image.asset
            Image.asset(
              activeDiceImage,
              width: 300,
            ),
            // 4. Кнопка TextButton со стилем
            TextButton(
              onPressed: () {
                // Логика смены картинки
                setState(() {
                  activeDiceImage = 'assets/images/dice-4.png'; 
                });
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.lime, // Цвет текста
                textStyle: const TextStyle(fontSize: 30), // Размер
                padding: const EdgeInsets.only(top: 20), // Отступ
              ),
              child: const Text("Roll Dice"),
            ),
          ],
        ),
      ),
    );
  }
}