import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quiz_controller.dart';
import '../widgets/answer_tile.dart';
import '../widgets/progress_bar.dart';
import '../widgets/animated_loading.dart';

class QuizPlayScreen extends StatelessWidget {
  const QuizPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final QuizController qc = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text('Quiz — ${qc.category.value} (${qc.difficulty.value})'),
        ),
      ),
      body: Obx(() {
        if (qc.isLoading.value) return const Center(child: AnimatedLoading());
        if (qc.questions.isEmpty) {
          return const Center(child: Text('No questions found'));
        }

        final q = qc.questions[qc.currentIndex.value];
        final total = qc.questions.length;
        final progress = (qc.currentIndex.value + 1) / total;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ProgressBar(value: progress),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Q ${qc.currentIndex.value + 1}/$total',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text('Score: ${qc.score.value}'),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.question,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ...List.generate(q.allAnswers.length, (i) {
                        final ans = q.allAnswers[i];
                        final isSel = qc.selectedAnswerIndex.value == i;
                        final reveal = qc.isAnswered.value;
                        final isCorrect = ans == q.correctAnswer;
                        return AnswerTile(
                          text: ans,
                          isSelected: isSel,
                          isCorrect: isCorrect,
                          reveal: reveal,
                          onTap: () {
                            if (!qc.isAnswered.value) qc.selectAnswer(i);
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: qc.isAnswered.value ? qc.nextQuestion : null,
                  child: const Text('Next'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
