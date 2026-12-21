import 'package:flutter/material.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final num1Controller = TextEditingController();
  final num2Controller = TextEditingController();
  String result = '';

  void calculate(String op) {
    double a = double.tryParse(num1Controller.text) ?? 0;
    double b = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      if (op == '+') {
        result = 'Result: ${a + b}';
      } else if (op == '-') {
        result = 'Result: ${a - b}';
      } else if (op == '*') {
        result = 'Result: ${a * b}';
      } else if (op == '/') {
        if (b == 0) {
          result = 'Cannot divide by zero';
        } else {
          result = 'Result: ${a / b}';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'First Number'),
            ),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Second Number'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => calculate('+'), child: const Text('+')),
                ElevatedButton(onPressed: () => calculate('-'), child: const Text('-')),
                ElevatedButton(onPressed: () => calculate('*'), child: const Text('×')),
                ElevatedButton(onPressed: () => calculate('/'), child: const Text('÷')),
              ],
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
