import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quiz_controller.dart';
import '../widgets/custom_button.dart';
import '../services/api_service.dart';

class QuizzesScreen extends StatefulWidget {
  const QuizzesScreen({super.key});

  @override
  _QuizzesScreenState createState() => _QuizzesScreenState();
}

class _QuizzesScreenState extends State<QuizzesScreen> {
  final QuizController qc = Get.find();
  final ApiService api = ApiService();
  List<Map<String, dynamic>> categories = [];
  int selectedCategoryId = 9;
  String difficulty = 'easy';

  @override
  void initState() {
    super.initState();
    _loadCats();
  }

  Future<void> _loadCats() async {
    categories = await api.fetchCategories();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: categories.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Category',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, idx) {
                        final c = categories[idx];
                        final isSel = selectedCategoryId == c['id'];
                        return GestureDetector(
                          onTap: () =>
                              setState(() => selectedCategoryId = c['id']),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSel
                                  ? const Color(0xFF7e6df3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFF9f8cca).withOpacity(0.4),
                              ),
                            ),
                            child: Text(
                              c['name'],
                              style: TextStyle(
                                color: isSel
                                    ? Colors.white
                                    : const Color(0xFF533b7c),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Difficulty',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: ['easy', 'medium', 'hard'].map((d) {
                      final sel = difficulty == d;
                      return GestureDetector(
                        onTap: () => setState(() => difficulty = d),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: sel ? const Color(0xFF7c589a) : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFF9f8cca).withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            d.toUpperCase(),
                            style: TextStyle(
                              color: sel
                                  ? const Color(0xFFab3cfc)
                                  : const Color(0xFF533b7c),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const Spacer(),
                  CustomButton(
                    label: 'Start Quiz',
                    onTap: () async {
                      // fetch and navigate to play
                      qc.category.value = categories.firstWhere(
                        (c) => c['id'] == selectedCategoryId,
                      )['name'];
                      qc.difficulty.value = difficulty;
                      await qc.fetchQuestions(
                        categoryId: selectedCategoryId,
                        diff: difficulty,
                      );
                      Get.toNamed('/play');
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
