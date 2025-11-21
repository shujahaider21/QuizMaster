import 'package:flutter/material.dart';

class AnswerTile extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool reveal;
  final VoidCallback onTap;

  const AnswerTile({
    super.key,
    required this.text,
    required this.onTap,
    this.isSelected = false,
    this.isCorrect = false,
    this.reveal = false,
  });

  Color _bgColor() {
    if (!reveal) return Colors.white;
    if (isCorrect) return const Color(0xFF7e6df3).withOpacity(0.15);
    if (isSelected && !isCorrect) return Colors.red.withOpacity(0.10);
    return Colors.white;
  }

  Color _borderColor() {
    if (!reveal) return const Color(0xFF9f8cca).withOpacity(0.4);
    if (isCorrect) return const Color(0xFF7e6df3);
    if (isSelected && !isCorrect) return Colors.red;
    return const Color(0xFF9f8cca).withOpacity(0.5);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: _bgColor(),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderColor(), width: isSelected ? 2 : 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (reveal)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCorrect
                      ? const Color(0xFF7e6df3)
                      : (isSelected ? Colors.red : Colors.grey.shade200),
                ),
                child: Icon(
                  isCorrect
                      ? Icons.check
                      : (isSelected ? Icons.close : Icons.help_outline),
                  size: 16,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
