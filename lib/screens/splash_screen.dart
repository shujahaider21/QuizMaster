import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/animated_loading.dart';
import 'dart:async';
import '../routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Delay then go to choose auth
    Timer(const Duration(milliseconds: 10000), () {
      Get.offNamed(Routes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7e6df3), Color(0xFF7c589a)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Splash image
              Image.asset(
                'assets/images/appicon.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              const Text(
                'QuizMaster',
                style: TextStyle(
                  fontSize: 28,
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              const AnimatedLoading(size: 52),
            ],
          ),
        ),
      ),
    );
  }
}
