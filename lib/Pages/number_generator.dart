
import 'dart:math';
import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState
    extends State<NumberGeneratorPage> {

  int number1 = Random().nextInt(100) + 1;
  int number2 = Random().nextInt(100) + 1;

  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  String result = '';

  void checkAnswer(int number) {
    if (attempts < 10) {
      setState(() {
        attempts++;

        if (number == max(number1, number2)) {
          correct++;
        } else {
          incorrect++;
        }

        if (attempts == 10) {
          if (correct >= 7) {
            result = 'You Won!';
          } else {
            result = 'You Lose!';
          }
        } else {
          number1 = Random().nextInt(100) + 1;
          number2 = Random().nextInt(100) + 1;

          while (number1 == number2) {
            number2 = Random().nextInt(100) + 1;
          }
        }
      });
    }
  }

  void resetGame() {
    setState(() {
      number1 = Random().nextInt(100) + 1;
      number2 = Random().nextInt(100) + 1;

      while (number1 == number2) {
        number2 = Random().nextInt(100) + 1;
      }

      correct = 0;
      incorrect = 0;
      attempts = 0;
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Number Generator',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  numberButton(number1),
                  numberButton(number2),
                ],
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Result',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Correct'),
                  Text(': $correct'),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Incorrect'),
                  Text(': $incorrect'),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                result,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: result == 'You Won!'
                      ? Colors.green
                      : Colors.red,
                ),
              ),

              const SizedBox(height: 15),

              Text('Attempts: $attempts / 10'),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: resetGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget numberButton(int number) {
    return InkWell(
      onTap: attempts == 10
          ? null
          : () => checkAnswer(number),
      child: Container(
        height: 90,
        width: 100,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$number',
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
