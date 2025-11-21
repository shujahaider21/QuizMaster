import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/custom_button.dart';
import '../routes.dart';

class ChooseAuthScreen extends StatelessWidget {
  const ChooseAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titleStyle = const TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Color(0xFF533b7c),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              'Ready to test your knowledge?',
              style: titleStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Login or create an account to save your progress and compete!',
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            CustomButton(
              label: 'Login',
              onTap: () => Get.toNamed(Routes.login),
            ),
            const SizedBox(height: 12),
            CustomButton(
              label: 'Sign Up',
              onTap: () => Get.toNamed(Routes.signup),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
