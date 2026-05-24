import 'package:assignment5/models/arithmetic_model.dart';
import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {

    int first = 0;
  int second = 0;
  int result = 0;
  late ArithmeticModel arithmeticModel;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                first = int.tryParse(value) ?? 0;
              },
              decoration: InputDecoration(
                labelText: "Enter first no",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 8),
            TextField(
              onChanged: (value) {
                second = int.tryParse(value) ?? 0;
              },
              decoration: InputDecoration(
                labelText: "Enter second no",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Simple state management OR Page lai refresh gara
                  setState(() {
                    arithmeticModel = ArithmeticModel(
                      first: first,
                      second: second,
                      radius: 0,
                    );
                    result = arithmeticModel.add();
                  });
                },
                child: Text("Add"),
              ),
            ),
            SizedBox(height: 8),

            Text("Result : $result", style: TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}