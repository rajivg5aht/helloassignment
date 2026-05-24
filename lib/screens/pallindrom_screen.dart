import 'package:assignment5/models/pallindrom_model.dart';
import 'package:flutter/material.dart';

class PallindromScreen extends StatefulWidget {
  const PallindromScreen({super.key});

  @override
  State<PallindromScreen> createState() => _PallindromScreenState();
}

class _PallindromScreenState extends State<PallindromScreen> {
  final _numberController = TextEditingController();
  bool? isPalindromeResult;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _numberController,
              decoration: const InputDecoration(labelText: 'Enter Number'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final model = PalindromeModel();
                setState(() {
                  isPalindromeResult = model.isPalindrome(
                    int.parse(_numberController.text),
                  );
                });
              },
              child: const Text('Check Palindrome'),
            ),
            const SizedBox(height: 16),
            if (isPalindromeResult != null)
              Text(
                isPalindromeResult!
                    ? 'It is a Palindrome'
                    : 'It is NOT a Palindrome',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}
