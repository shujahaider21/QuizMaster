import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final int score = args['score'] ?? 0;
    final int total = args['total'] ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              'Your Score',
              style: TextStyle(fontSize: 16, color: const Color(0xFF533b7c)),
            ),
            const SizedBox(height: 8),
            Text(
              '$score / $total',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7e6df3),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Thanks for playing! Your result has been saved to your profile.',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Get.offAllNamed('/home'),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
