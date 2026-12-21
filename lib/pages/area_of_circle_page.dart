import 'package:flutter/material.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final radiusController = TextEditingController();
  String result = '';

  void calculateArea() {
    double r = double.tryParse(radiusController.text) ?? 0;
    double area = 3.14 * r * r;
    setState(() {
      result = 'Area: ${area.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Radius'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: calculateArea, child: const Text('Calculate')),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
