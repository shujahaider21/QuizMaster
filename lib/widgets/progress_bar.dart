import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  final double value; // 0.0 - 1.0
  final double height;
  const ProgressBar({super.key, required this.value, this.height = 8});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: const Color(0xFF9f8cca).withOpacity(0.2),
        valueColor: const AlwaysStoppedAnimation(Color(0xFF7e6df3)),
      ),
    );
  }
}
