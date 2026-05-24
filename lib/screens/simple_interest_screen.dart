import 'package:assignment5/models/simple_interest_model.dart';
import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  double principal = 0;
  double rate = 0;
  double time = 0;
  double result = 0;

  late SimpleInterestModel simpleInterestModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                principal = double.tryParse(value) ?? 0;
              },

              decoration: const InputDecoration(
                labelText: "Enter Principal",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              onChanged: (value) {
                rate = double.tryParse(value) ?? 0;
              },

              decoration: const InputDecoration(
                labelText: "Enter Rate",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              onChanged: (value) {
                time = double.tryParse(value) ?? 0;
              },

              decoration: const InputDecoration(
                labelText: "Enter Time",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    simpleInterestModel = SimpleInterestModel(
                      principal: principal,
                      rate: rate,
                      time: time,
                    );

                    result = simpleInterestModel.calculateInterest();
                  });
                },

                child: const Text("Calculate"),
              ),
            ),

            const SizedBox(height: 8),

            Text("Result : $result", style: const TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
